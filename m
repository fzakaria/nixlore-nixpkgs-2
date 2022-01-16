From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumina.lumina: add code specific to NixOS
Date: Sun, 16 Jan 2022 15:32:23 +0000
Message-ID: <154757.rc785457983@nixpkgs.nixlore.dev>
In-Reply-To: <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
References: <154757@nixpkgs.nixlore.dev> <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154757#discussion_r785457983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
> @@ -34,14 +44,22 @@ mkDerivation rec {
>    ];
>  
>    buildInputs = [
> +    acpi
> +    alsa-utils
> +    brightnessctl
> +    coreutils

```suggestion
```

This should be part of stdenv already.
