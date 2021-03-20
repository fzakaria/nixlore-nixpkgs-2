From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 20 Mar 2021 23:31:01 +0000
Message-ID: <116067.rc598185726@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r598185726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,47 @@
> +{ fetchzip, lib, stdenv, which }:
> +
> +let
> +  pname = "empty";
> +  version = "0.6.21b";
> +in stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "empty";
  version = "0.6.21b";
```
