From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexfiend: init at 2.16.0
Date: Mon, 26 Jun 2023 19:30:53 +0000
Message-ID: <230168.rc1242668839@nixpkgs.nixlore.dev>
In-Reply-To: <230168.patch.6e3e0b14d7e4@nixpkgs.nixlore.dev>
References: <230168@nixpkgs.nixlore.dev> <230168.patch.6e3e0b14d7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230168#discussion_r1242668839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/hexfiend/default.nix b/pkgs/os-specific/darwin/hexfiend/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchurl, undmg, ... }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.16.0";
> +  pname = "hexfiend";
> +
> +  src = fetchurl {
> +    inherit version;

```suggestion
```
