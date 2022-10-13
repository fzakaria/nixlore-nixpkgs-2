From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-cli: init at 1.2.1
Date: Thu, 13 Oct 2022 00:31:43 +0000
Message-ID: <187927.rc994004759@nixpkgs.nixlore.dev>
In-Reply-To: <187927.patch.437ae8dfd5f2@nixpkgs.nixlore.dev>
References: <187927@nixpkgs.nixlore.dev> <187927.patch.437ae8dfd5f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187927#discussion_r994004759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-cli/default.nix b/pkgs/tools/security/jd-cli/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-5d3ZLuzoEkPjh01uL/BuhJ6kevLdsm1P4PMLkEWaVUM=";
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  inherit pname version src;
> +
> +  buildInputs = [ maven makeWrapper ];

```suggestion
  nativeBuildInputs = [ maven makeWrapper ];
```
