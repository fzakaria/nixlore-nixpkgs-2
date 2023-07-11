From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:23:19 +0000
Message-ID: <235226.rc1259903119@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259903119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  outputs = [
> +    # binary and libraries e.g. bin/catboost, lib/catboost.so, etc.
> +    "out"
> +    # libraries required for Python, R, etc. support
> +    # see https://catboost.ai/en/docs/installation/build-native-artifacts#targets
> +    "dev"
> +  ];

```suggestion
  outputs = [ "out" "dev" ];
```
this should follow the standard outputs outlines in the nixpkgs doc
