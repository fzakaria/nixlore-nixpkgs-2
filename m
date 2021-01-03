From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 09:37:42 +0000
Message-ID: <108275.rc550981422@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.cea2b9eff478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550981422
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -109,21 +119,21 @@ let
> [...]
> +    copyartifacts = callPackage ./plugins/copyartifacts.nix pluginArgs;
> +    extrafiles = callPackage ./plugins/extrafiles.nix pluginArgs;
>    };
>  
>  in pythonPackages.buildPythonApplication rec {
>    pname = "beets";
> -  version = "1.4.9";
> +  version = "unstable-2020-12-22";

```suggestion
  # The stable version 1.4.9 is 1000 behinds master, and includes many bug fixes 
  # and improvements. It also doesn't require bs1770gain. See:
  # - https://github.com/NixOS/nixpkgs/pull/90504
  # - https://discourse.beets.io/t/forming-a-beets-core-team/639
  version = "unstable-2020-12-22";
```
