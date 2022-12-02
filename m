From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfrs: init at 0.0.7
Date: Fri, 02 Dec 2022 23:16:35 +0000
Message-ID: <204179.rc1038618878@nixpkgs.nixlore.dev>
In-Reply-To: <204179.patch.276177598846@nixpkgs.nixlore.dev>
References: <204179@nixpkgs.nixlore.dev> <204179.patch.276177598846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204179#discussion_r1038618878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dfrs/default.nix b/pkgs/tools/system/dfrs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  pname = "dfrs";
> +  version = "0.0.7";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname;
> +  inherit version;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "dfrs";
  version = "0.0.7";

```
