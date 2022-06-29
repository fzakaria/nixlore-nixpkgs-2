From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngloss: init at unstable-2020-11-25
Date: Wed, 29 Jun 2022 01:57:32 +0000
Message-ID: <179345.rc909131592@nixpkgs.nixlore.dev>
In-Reply-To: <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
References: <179345@nixpkgs.nixlore.dev> <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179345#discussion_r909131592
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngloss/default.nix b/pkgs/tools/graphics/pngloss/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, libpng, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pngloss";
> +  version = "unstable-25-11-2020";

```suggestion
  version = "unstable-2020-11-25";
```
