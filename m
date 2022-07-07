From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 20:03:46 +0000
Message-ID: <177538.rc916239017@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916239017
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -22,6 +22,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1al6nr492nzbm8ql02xhzwci2kwb1advnkaky3j9636jf08v41hd";
>    };
>  
> +  patches = [
> +    # https://gitlab.gnome.org/GNOME/libgudev/-/merge_requests/27

Could use some love 😉
