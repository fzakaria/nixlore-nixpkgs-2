From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {anytype-legacy,anytype}: 0.31.0 -> 0.32.0
Date: Wed, 21 Jun 2023 17:17:37 +0000
Message-ID: <237955.rc1237339889@nixpkgs.nixlore.dev>
In-Reply-To: <237955.patch.6b6e151cabf8@nixpkgs.nixlore.dev>
References: <237955@nixpkgs.nixlore.dev> <237955.patch.6b6e151cabf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237955#discussion_r1237339889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anytype/legacy.nix b/pkgs/applications/misc/anytype/legacy.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "anytype";
> +  version = "0.31.8";
> +  name = "Anytype-${version}";
> +  nameExecutable = pname;

```suggestion
```
