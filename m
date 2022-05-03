From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: desktop choice missing in summary
Date: Tue, 03 May 2022 20:47:21 +0000
Message-ID: <171441.c1116618328@nixpkgs.nixlore.dev>
In-Reply-To: <171441@nixpkgs.nixlore.dev>
References: <171441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171441#issuecomment-1116618328
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems status isn't set by the `packagechooser` module upstream (see: [PackageChooserViewStep.cpp](https://github.com/calamares/calamares/blob/287e89e760977f8e37c205ed848f4e32fc83aabe/src/modules/packagechooser/PackageChooserViewStep.cpp) vs [PackageChooserQmlViewStep.cpp](https://github.com/calamares/calamares/blob/287e89e760977f8e37c205ed848f4e32fc83aabe/src/modules/packagechooserq/PackageChooserQmlViewStep.cpp)). I'll test a fix and make an upstream pr so that it will work in the next release of calamares
