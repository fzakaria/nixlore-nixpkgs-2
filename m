From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: rename from lm_sensors to match the package's name
Date: Sun, 17 Apr 2022 03:01:35 +0000
Message-ID: <168998.rc851695263@nixpkgs.nixlore.dev>
In-Reply-To: <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
References: <168998@nixpkgs.nixlore.dev> <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168998#discussion_r851695263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -62,7 +62,7 @@ super: lib.trivial.pipe super [
>      patches = [
>        (substituteAll {
>          src = ./extensionOverridesPatches/freon_at_UshakovVasilii_Github.yahoo.com.patch;
> -        inherit hddtemp liquidctl lm_sensors procps smartmontools;
> +        inherit hddtemp liquidctl lm-sensors procps smartmontools;

This will not work, needs to be a bash variable.
