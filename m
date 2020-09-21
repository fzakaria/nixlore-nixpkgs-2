From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 10:06:10 +0000
Message-ID: <98316.rc491926668@nixpkgs.nixlore.dev>
In-Reply-To: <98316.patch.f6b85b9f9284@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.patch.f6b85b9f9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491926668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
> @@ -32,16 +51,15 @@ stdenv.mkDerivation rec {
> [...]
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +    };
> +  };
>  
>    meta = with stdenv.lib; {
> +    description = "Collection of GSettings schemas for settings shared by various components of a desktop";
> +    license = licenses.lgpl21Only;

https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/commit/2ed0759bf9d17d50f43b906d25d4082c82eca89b
