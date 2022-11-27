From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocm-related: build documentation by default
Date: Sun, 27 Nov 2022 21:17:11 +0000
Message-ID: <203301.rc1033010939@nixpkgs.nixlore.dev>
In-Reply-To: <203301.patch.cb9a0690cbe5@nixpkgs.nixlore.dev>
References: <203301@nixpkgs.nixlore.dev> <203301.patch.cb9a0690cbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203301#discussion_r1033010939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopengemm/default.nix b/pkgs/development/libraries/miopengemm/default.nix
> @@ -6,24 +6,19 @@
> [...]
> -, doxygen ? null
> -, sphinx ? null
> -, python3Packages ? null
> +, texlive
> +, doxygen
> +, sphinx
> +, python3Packages
>  , openblas ? null

```suggestion
, openblas
```
