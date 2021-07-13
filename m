From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 13 Jul 2021 20:47:05 +0000
Message-ID: <130089.rc669098541@nixpkgs.nixlore.dev>
In-Reply-To: <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r669098541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/re3/default.nix b/pkgs/games/re3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, callPackage
> +, fetchFromGitHub
> +}:
> +
> +{
> +  re3 = callPackage ./base.nix rec {
> +    pname = "re3";
> +    version = "12-07-2021";

```suggestion
    version = "unstable-12-07-2021";
```
Why are we not using the same source for all packages?
