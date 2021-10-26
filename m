From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notcurses: 2.4.2 -> 2.4.8
Date: Tue, 26 Oct 2021 20:07:54 +0000
Message-ID: <143031.rc736880221@nixpkgs.nixlore.dev>
In-Reply-To: <143031.patch.8a4c3288ad01@nixpkgs.nixlore.dev>
References: <143031@nixpkgs.nixlore.dev> <143031.patch.8a4c3288ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143031#discussion_r736880221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/notcurses/default.nix b/pkgs/development/libraries/notcurses/default.nix
> @@ -6,15 +6,14 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "notcurses";
> -  version = "2.4.2";
> +  version = "2.4.8";
>  
>    src = fetchFromGitHub {
>      owner = "dankamongmen";

You forgot to bump the hash.
