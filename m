From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.1.9 -> 3.2.5
Date: Wed, 17 Feb 2021 10:26:07 +0000
Message-ID: <112414.rc577494406@nixpkgs.nixlore.dev>
In-Reply-To: <112414.patch.640a9293935a@nixpkgs.nixlore.dev>
References: <112414@nixpkgs.nixlore.dev> <112414.patch.640a9293935a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112414#discussion_r577494406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -1,17 +1,18 @@
>  { lib, stdenv, fetchFromGitHub, cmake, ninja, pkg-config, python3Packages
>  , boost, rapidjson, qtbase, qtsvg, igraph, spdlog, wrapQtAppsHook
> -, fmt, graphviz, llvmPackages ? null
> +, fmt, graphviz, llvmPackages
> +, z3

```suggestion
, fmt, graphviz, llvmPackages, z3
```
