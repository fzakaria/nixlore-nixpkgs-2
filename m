From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: build documentation on aarch64-darwin again
Date: Tue, 07 Sep 2021 02:36:10 +0000
Message-ID: <136805.rc703136182@nixpkgs.nixlore.dev>
In-Reply-To: <136805.patch.8c60eaa66a7b@nixpkgs.nixlore.dev>
References: <136805@nixpkgs.nixlore.dev> <136805.patch.8c60eaa66a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136805#discussion_r703136182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
> @@ -8,12 +8,6 @@
>  , libfido2
>  }:
>  
> -let
> -  # pandoc is currently broken on aarch64-darwin
> -  # because of missing ghc
> -  brokenPandoc = stdenv.isDarwin && stdenv.isAarch64;
> -in

I think we also did this in exa btw.
