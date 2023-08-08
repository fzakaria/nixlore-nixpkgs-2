From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: add option to only propagate known pkgConfigModules
Date: Tue, 08 Aug 2023 01:51:42 +0000
Message-ID: <247760.c1668792937@nixpkgs.nixlore.dev>
In-Reply-To: <247760@nixpkgs.nixlore.dev>
References: <247760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247760#issuecomment-1668792937
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried fixing more packages in https://github.com/maralorn/nixpkgs/commit/eb3b743cc695a5bf0bb7536c59708ac67204fa57, sadly I am stuck with building `webkit2gtk3-javascriptcore` because of `libthai`. Either I am not adding the pkgConfigModules annotation to the correct libthai package or libthai is not recognized as a dependency all along or something else is going wrong. Either way I don’t get it. Probably just a mistake by me.
