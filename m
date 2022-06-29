From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Wed, 29 Jun 2022 20:42:04 +0000
Message-ID: <179582.rc910395536@nixpkgs.nixlore.dev>
In-Reply-To: <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev> <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#discussion_r910395536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,50 +1,52 @@
> [...]
> +, gawk, util-linux, xorg, glib, dbus-glib, zlib, bbe
>  , kernel ? null, libsOnly ? false
> -, undmg, fetchurl
> +, fetchurl, undmg, perl, autoPatchelfHook
>  }:
>  
> +with lib;
> +

```suggestion
```
Please prefix with lib. or use it locally.
