From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Sun, 26 Feb 2023 05:07:54 +0000
Message-ID: <218239.rc1118020462@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.4cc722ec6e74@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.4cc722ec6e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1118020462
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/togl/default.nix b/pkgs/development/libraries/togl/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, fetchurl
> +, libGL
> +, tcl
> +, tk
> +, xorg

```suggestion
, libX11
, libXmu
```
