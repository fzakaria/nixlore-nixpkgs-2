From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openapi-core: 0.16.4 -> 0.16.5
Date: Sat, 21 Jan 2023 19:39:07 +0000
Message-ID: <211887.rc1083327543@nixpkgs.nixlore.dev>
In-Reply-To: <211887.patch.18336a3538c1@nixpkgs.nixlore.dev>
References: <211887@nixpkgs.nixlore.dev> <211887.patch.18336a3538c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211887#discussion_r1083327543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
> @@ -104,6 +104,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Client-side and server-side support for the OpenAPI Specification v3";
>      homepage = "https://github.com/p1c2u/openapi-core";
> +    changelog = "https://github.com/p1c2u/openapi-core/releases/tag/${version}"

```suggestion
    changelog = "https://github.com/p1c2u/openapi-core/releases/tag/${version}";
```
@fabaff That's not a changelog. Those are just release notes for the latest release.
