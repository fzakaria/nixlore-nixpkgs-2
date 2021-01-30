From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orchis: init at 2021-01-22
Date: Sat, 30 Jan 2021 20:16:11 +0000
Message-ID: <111347.rc567309493@nixpkgs.nixlore.dev>
In-Reply-To: <111347.patch.d6273c4397d0@nixpkgs.nixlore.dev>
References: <111347@nixpkgs.nixlore.dev> <111347.patch.d6273c4397d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111347#discussion_r567309493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis/default.nix b/pkgs/data/themes/orchis/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  preInstall = "mkdir -p $out/share/themes";
> +  installPhase = "bash install.sh -d $out/share/themes" + lib.optionalString (accentColor != "blue") " -t ${accentColor}";
> +
> +  meta = with stdenv.lib; {
> +    description = "Orchis is a Material Design theme for GNOME/GTK based desktop environments.";

```suggestion
    description = "A Material Design theme for GNOME/GTK based desktop environments";
```
