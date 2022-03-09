From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Wed, 09 Mar 2022 00:16:08 +0000
Message-ID: <163388.rc822183939@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r822183939
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/default.nix b/pkgs/tools/wayland/wl-gammactl/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub
> +, meson, pkg-config, ninja, git
> +, wayland, wayland-scanner, wlroots, wayland-protocols, gtk3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wl-gammactl";
> +  version = "master-20210913";

```suggestion
  version = "unstable-2021-09-13";
```
