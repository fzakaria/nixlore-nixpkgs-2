From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 11:23:01 +0000
Message-ID: <88767.rc429626111@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.d8ad99d3f565@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.d8ad99d3f565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429626111
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcroco/default.nix b/pkgs/development/libraries/libcroco/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "GNOME CSS2 parsing and manipulation toolkit";
> +    homepage = https://gitlab.gnome.org/GNOME/libcroco;

Please use quotes for URLs (as per RFC45)
