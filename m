From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpp-fcl, python3Packages.hpp-fcl: init at 2.3.3
Date: Mon, 29 May 2023 08:39:06 +0000
Message-ID: <232854.rc1209077439@nixpkgs.nixlore.dev>
In-Reply-To: <232854.patch.f3da1b7c97bc@nixpkgs.nixlore.dev>
References: <232854@nixpkgs.nixlore.dev> <232854.patch.f3da1b7c97bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232854#discussion_r1209077439
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpp-fcl/default.nix b/pkgs/development/libraries/hpp-fcl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hpp-fcl";
> +  version = "2.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "humanoid-path-planner";
> +    repo = finalAttrs.pname;
> +    rev = "7e8fde64a5d2c2412325f6cb5d78623bf2409176";

```suggestion
    rev = "v${finalAttrs.version}";
```
