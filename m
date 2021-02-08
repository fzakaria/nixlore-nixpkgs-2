From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonnmotion: init at 3.0.1
Date: Mon, 08 Feb 2021 20:19:58 +0000
Message-ID: <112432.rc572343883@nixpkgs.nixlore.dev>
In-Reply-To: <112432.patch.8106651e6f15@nixpkgs.nixlore.dev>
References: <112432@nixpkgs.nixlore.dev> <112432.patch.8106651e6f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112432#discussion_r572343883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bonnmotion/default.nix b/pkgs/development/tools/misc/bonnmotion/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, lib, fetchurl, substituteAll, unzip, bash, jre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bonnmotion";
> +  version = "3.0.1";
> +
> +  src = fetchurl {
> +    url = "https://sys.cs.uos.de/bonnmotion/src/bonnmotion-3.0.1.zip";

```suggestion
    url = "https://sys.cs.uos.de/bonnmotion/src/bonnmotion-${version}.zip";
```
