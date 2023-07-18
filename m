From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:54:09 +0000
Message-ID: <240498.rc1267296612@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266038615@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266038615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267296612
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/manifest.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/manifest.py
> @@ -0,0 +1,38 @@
> +import json
> +import logging
> +from pathlib import Path
> +from typing import (
> +    Any,
> +    TypeAlias,
> +)

https://github.com/ConnorBaker/cuda-redist-find-features/commit/7dd36c14299701412129a4a258147819c69106a4
