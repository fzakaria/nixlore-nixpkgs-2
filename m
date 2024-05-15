From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Wed, 15 May 2024 07:49:59 +0000
Message-ID: <221729.rc1601133154@nixpkgs.nixlore.dev>
In-Reply-To: <221729.patch.b2b37b543e43@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.patch.b2b37b543e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1601133154
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-blezz/package.nix b/pkgs/by-name/ro/rofi-blezz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ./0001-Patch-plugindir-to-output.patch
> +    ./0002-Patch-add-cairo.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook3
```
