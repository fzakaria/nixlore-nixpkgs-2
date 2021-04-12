From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Mon, 12 Apr 2021 21:20:55 +0000
Message-ID: <119261.rc611962464@nixpkgs.nixlore.dev>
In-Reply-To: <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev> <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#discussion_r611962464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ignite/default.nix b/pkgs/applications/virtualization/ignite/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:
> +
> +
> +buildGoPackage rec{

```suggestion
{ lib, stdenv, fetchFromGitHub, cni-plugins, go, buildGoPackage, firecracker, containerd, runc }:

buildGoPackage rec {
```
