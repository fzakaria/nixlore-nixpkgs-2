From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid: 1.3.3 -> 1.3.4
Date: Tue, 03 Jan 2023 16:42:43 +0000
Message-ID: <206833.rc1060762940@nixpkgs.nixlore.dev>
In-Reply-To: <206833.patch.791c45adacf5@nixpkgs.nixlore.dev>
References: <206833@nixpkgs.nixlore.dev> <206833.patch.791c45adacf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206833#discussion_r1060762940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -49,6 +50,7 @@ python3Packages.buildPythonApplication rec {
>        python3Packages.gbinder-python
>        python3Packages.pygobject3
>        python3Packages.pyclip
> +      bash

```suggestion
```
nixos always has a /bin/sh
