From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 2019-05-03 -> 0.0.3
Date: Wed, 03 Feb 2021 07:55:11 +0000
Message-ID: <111698.rc569197638@nixpkgs.nixlore.dev>
In-Reply-To: <111698.patch.c6c186f4107a@nixpkgs.nixlore.dev>
References: <111698@nixpkgs.nixlore.dev> <111698.patch.c6c186f4107a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111698#discussion_r569197638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -1,26 +1,22 @@
> [...]
>  
>    # too many impure/platform-dependent tests
>    doCheck = false;
>  
> -  cargoSha256 = "186hwzdpy7j0gw7491qx02vy4di5md47hipf1xxi1qccvmcfghwh";
> -
> -  makeFlags =
> -    [ "CARGO=${cargo}/bin/cargo" "PREFIX=$(out)" "PROFILE=release" "INSTALLDIR_MAN=$(out)/share/man/man1" ]

I think this is still required.
