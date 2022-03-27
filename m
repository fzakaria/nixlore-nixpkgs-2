From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Sun, 27 Mar 2022 23:13:03 +0000
Message-ID: <165691.rc835976807@nixpkgs.nixlore.dev>
In-Reply-To: <165691.patch.97f06b5e0b39@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev> <165691.patch.97f06b5e0b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#discussion_r835976807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/byzanz/default.nix b/pkgs/applications/video/byzanz/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation {
>    pname = "byzanz";
>  
>    src = fetchgit {
> -    url = "git://github.com/GNOME/byzanz";
> +    url = "https://github.com/GNOME/byzanz";

Does not exist, should go to `https://gitlab.gnome.org/Archive/byzanz`
