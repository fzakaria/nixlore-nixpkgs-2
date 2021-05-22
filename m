From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlrctl: init at 0.2.1
Date: Sat, 22 May 2021 15:13:17 +0000
Message-ID: <123848.rc637415275@nixpkgs.nixlore.dev>
In-Reply-To: <123848.patch.ae21c4657350@nixpkgs.nixlore.dev>
References: <123848@nixpkgs.nixlore.dev> <123848.patch.ae21c4657350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123848#discussion_r637415275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlrctl/default.nix b/pkgs/tools/wayland/wlrctl/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchFromSourcehut, cmake, meson, pkg-config, libxkbcommon, wayland, scdoc, ninja }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wlrctl-${version}";
> +  version = "0.2.1";
> +  src = fetchFromSourcehut {

```suggestion
  pname = "wlrctl";
  version = "0.2.1";

  src = fetchFromSourcehut {
```
