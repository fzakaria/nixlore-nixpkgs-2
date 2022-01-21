From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdat2img: init at unstable-2021-11-9
Date: Fri, 21 Jan 2022 16:20:11 +0000
Message-ID: <145206.rc789798092@nixpkgs.nixlore.dev>
In-Reply-To: <145206.patch.857d2878552a@nixpkgs.nixlore.dev>
References: <145206@nixpkgs.nixlore.dev> <145206.patch.857d2878552a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145206#discussion_r789798092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sdat2img/default.nix b/pkgs/tools/filesystems/sdat2img/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub, python3, makeWrapper }:
> +
> +stdenv.mkDerivation {
> +  pname = "sdat2img";
> +
> +  version = "unstable-2021-11-09";

```suggestion
  pname = "sdat2img";
  version = "unstable-2021-11-09";
```
