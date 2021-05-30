From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 08:18:14 +0000
Message-ID: <124315.rc642039741@nixpkgs.nixlore.dev>
In-Reply-To: <124315.patch.6aae2894ef8a@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.patch.6aae2894ef8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642039741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix b/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix
> @@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
>  
>    uuid = "EasyScreenCast@iacopodeenosee.gmail.com";

It should probably be okay to rename the attribute without keeping the old one. This is not really an API we promised to keep; Hyrum, or not.
