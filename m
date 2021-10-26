From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix hash
Date: Tue, 26 Oct 2021 12:09:35 +0000
Message-ID: <142917.rc736468425@nixpkgs.nixlore.dev>
In-Reply-To: <142917.patch.0fb60ce16b61@nixpkgs.nixlore.dev>
References: <142917@nixpkgs.nixlore.dev> <142917.patch.0fb60ce16b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142917#discussion_r736468425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -31,7 +31,7 @@ mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://download.calibre-ebook.com/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-9ymHEpTHDUM3NAGoeSETzKRLKgJLRY4eEli6N5lbZug=";
> +    sha256 = "058dqqxhc3pl4is1idlnc3pz80k4r681d5aj4a26v9acp8j7zy4f";

Why is the hash in the old format?
