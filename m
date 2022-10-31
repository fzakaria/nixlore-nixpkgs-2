From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 16:27:58 +0000
Message-ID: <198738.c1297351841@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1297351841
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fear is that the mobile toolchains will break again with the way they're done atm, although as long as `pkgsCrosstoolNg` doesn't mess with the current Cross-compile chain in nixpkgs I don't have a big objection. Along with that if we have that package-set we should make it clear who the exact maintainers of that are, or that it's not 100% supported quite yet, this would be an attempt to lower the maintenance burden.
