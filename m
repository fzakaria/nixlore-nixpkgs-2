From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 16:32:36 +0000
Message-ID: <105155.rc532058392@nixpkgs.nixlore.dev>
In-Reply-To: <105155.patch.455774e54666@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.patch.455774e54666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532058392
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -14,12 +14,12 @@ with pkgs;
> [...]
> -    , self # is pythonPackagesHostTarget
> -    , pythonPackagesTargetTarget
> +    , pythonOnBuildForBuild
> +    , pythonOnBuildForHost
> +    , pythonOnBuildForTarget
> +    , pythonOnHostForHost
> +    , pythonOnTargetForTarget
> +    , self # is pythonOnHostForTarget.pkgs

```suggestion
    , self # is pythonOnHostForTarget
```
