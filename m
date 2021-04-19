From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock-effects: 1.6-2 -> 1.6-3
Date: Mon, 19 Apr 2021 16:25:12 +0000
Message-ID: <119869.rc615997030@nixpkgs.nixlore.dev>
In-Reply-To: <119869.patch.e218eaee93d9@nixpkgs.nixlore.dev>
References: <119869@nixpkgs.nixlore.dev> <119869.patch.e218eaee93d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119869#discussion_r615997030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -1,18 +1,27 @@
> [...]
> +, gdk-pixbuf
> +, pam
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "swaylock-effects";
> -  version = "v1.6-2";
> +  version = "v1.6-3";

```suggestion
  version = "1.6-3";
```
