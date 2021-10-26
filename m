From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.29.0 -> 5.30.0
Date: Tue, 26 Oct 2021 03:36:44 +0000
Message-ID: <142902.rc736117381@nixpkgs.nixlore.dev>
In-Reply-To: <142902.rc736109072@nixpkgs.nixlore.dev>
References: <142902@nixpkgs.nixlore.dev> <142902.rc736109072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142902#discussion_r736117381
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -27,19 +27,20 @@
> [...]
>  mkDerivation rec {
>    pname = "calibre";
> -  version = "5.29.0";
> +  version = "5.30.0";
>  
>    src = fetchurl {
>      url = "https://download.calibre-ebook.com/${version}/${pname}-${version}.tar.xz";
>      sha256 = "sha256-9ymHEpTHDUM3NAGoeSETzKRLKgJLRY4eEli6N5lbZug=";

Ended up updating;
