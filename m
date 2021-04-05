From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaPlugins.rawmouse: init at 1.0.13
Date: Mon, 05 Apr 2021 15:38:36 +0000
Message-ID: <118581.rc607158039@nixpkgs.nixlore.dev>
In-Reply-To: <118581.patch.e3d05e010d1f@nixpkgs.nixlore.dev>
References: <118581@nixpkgs.nixlore.dev> <118581.patch.e3d05e010d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118581#discussion_r607158039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/plugins.nix b/pkgs/applications/misc/cura/plugins.nix
> @@ -32,6 +32,34 @@ let
> [...]
> +        mkdir -p $out/lib/cura/plugins/RawMouse
> +        cp -rv . $out/lib/cura/plugins/RawMouse/
> +      '';
> +
> +      meta = with lib; {
> +        description = "Cura plugin for HID mice such as 3Dconnexion spacemouse";
> +        homepage = "https://github.com/smartavionics/RawMouse";
> +        license = licenses.agpl3;

agpl3Only or agpl3Plus?
