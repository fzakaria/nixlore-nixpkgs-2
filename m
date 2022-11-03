From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2022.20 -> 2022.43
Date: Thu, 03 Nov 2022 08:52:27 +0000
Message-ID: <197942.rc1012631194@nixpkgs.nixlore.dev>
In-Reply-To: <197942.patch.97217d8cdfd6@nixpkgs.nixlore.dev>
References: <197942@nixpkgs.nixlore.dev> <197942.patch.97217d8cdfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197942#discussion_r1012631194
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -2,29 +2,29 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vlang";
> -  version = "weekly.2022.20";
> +  version = "weekly.2022.43";

2 days ago, 0.3.2 is released which is newer than this. Shouldn't we just use that one?
