From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpaperd: init at 0.2.0
Date: Fri, 09 Dec 2022 15:39:44 +0000
Message-ID: <205315.rc1044577417@nixpkgs.nixlore.dev>
In-Reply-To: <205315.patch.2bb6a27de825@nixpkgs.nixlore.dev>
References: <205315@nixpkgs.nixlore.dev> <205315.patch.2bb6a27de825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205315#discussion_r1044577417
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wpaperd/default.nix b/pkgs/tools/wayland/wpaperd/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, libxkbcommon }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, libxkbcommon }:

rustPlatform.buildRustPackage rec {
```
