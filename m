From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fx_cast_bridge: adopt buildNpmPackage; rename to fx-cast-bridge
Date: Wed, 26 Jul 2023 17:08:45 +0000
Message-ID: <245562.rc1275261414@nixpkgs.nixlore.dev>
In-Reply-To: <245562.r1548224334@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev> <245562.r1548224334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562#discussion_r1275261414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fx_cast/bridge.nix b/pkgs/tools/misc/fx_cast/bridge.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "hensm";
> +    repo = "fx_cast";
> +    rev = "v${version}";
> +    hash = "sha256-hB4NVJW2exHoKsMp0CKzHerYgj8aR77rV+ZsCoWA1Dg=";
> +  };
> +  sourceRoot = "./source/app";

```suggestion
  sourceRoot = "source/app";
```
