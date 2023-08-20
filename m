From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 16:02:58 +0000
Message-ID: <250249.rc1299399982@nixpkgs.nixlore.dev>
In-Reply-To: <250249.rc1299339626@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.rc1299339626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299399982
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
> -      sha256 = "a48ab749a1a12ab4d9137286b1f23d642c29da59845b2bafc8f64e052cf06f3e";
> -    };
> -  fakeGit = writeScriptBin "git" ''
> -    #! ${stdenv.shell} -e
> -    if [ "$1" = "describe" ]; then
> -      echo "${version}"
> -    fi
> -  '';

Going to restore this as well.
