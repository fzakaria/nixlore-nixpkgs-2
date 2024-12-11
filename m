From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Wed, 11 Dec 2024 21:41:06 +0000
Message-ID: <238757.rc1881039876@nixpkgs.nixlore.dev>
In-Reply-To: <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.patch.c609f1e37134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1881039876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttaenc/package.nix b/pkgs/by-name/tt/ttaenc/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchurl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "ttaenc";

```suggestion
  pname = "ttaenc";
```
`name` is automatically generated based on pname and version.
