From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Sat, 10 Jun 2023 12:09:14 +0000
Message-ID: <123716.rc1225322221@nixpkgs.nixlore.dev>
In-Reply-To: <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r1225322221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv
> +, autoPatchelfHook
> +, fetchurl
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "1config";

```suggestion
  pname = "1config";
```
