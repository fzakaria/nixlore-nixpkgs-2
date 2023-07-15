From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv: `replaceStdenv = ccacheStdenv` cause llvmPackages.stdenv could not find clang
Date: Sat, 15 Jul 2023 09:19:10 +0000
Message-ID: <243397.c1636718248@nixpkgs.nixlore.dev>
In-Reply-To: <243397@nixpkgs.nixlore.dev>
References: <243397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243397#issuecomment-1636718248
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang` was taken into account by ccache [here](https://github.com/NixOS/nixpkgs/blob/b1db2c5a91d1188a352f1c812918acd8c321ddaa/pkgs/development/tools/misc/ccache/default.nix#L103), but something does not work, makes `unwrappedCC` there is always gcc instead of clang.
