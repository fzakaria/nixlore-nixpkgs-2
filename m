From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-burn: init at 2021-04-29
Date: Thu, 22 Jul 2021 11:31:17 +0000
Message-ID: <130159.rc674714017@nixpkgs.nixlore.dev>
In-Reply-To: <130159.patch.49f3d95f4331@nixpkgs.nixlore.dev>
References: <130159@nixpkgs.nixlore.dev> <130159.patch.49f3d95f4331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130159#discussion_r674714017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub, addOpenGLRunpath, cudatoolkit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gpu-burn";
> +  version = "2021-04-29";

```suggestion
  version = "unstable-2021-04-29";
```
