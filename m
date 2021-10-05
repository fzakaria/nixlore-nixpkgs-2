From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 05 Oct 2021 20:06:30 +0000
Message-ID: <124435.rc722625055@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r722625055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitLab, rustPlatform, }:
> +
> +rustPlatform.buildRustPackage rec {
> +
> +  pname = "matrix-conduit";

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "matrix-conduit";
```
