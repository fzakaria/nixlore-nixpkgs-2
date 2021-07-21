From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtscreen: unbreak
Date: Wed, 21 Jul 2021 23:13:38 +0000
Message-ID: <130989.rc674404082@nixpkgs.nixlore.dev>
In-Reply-To: <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
References: <130989@nixpkgs.nixlore.dev> <130989.patch.5871962ba579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130989#discussion_r674404082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/virtscreen/default.nix b/pkgs/tools/admin/virtscreen/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, python3Packages
> +, x11vnc
> +, xrandr
> +, libGL
> +, libsForQt5

```suggestion
```
