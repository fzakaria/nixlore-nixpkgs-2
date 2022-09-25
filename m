From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 25 Sep 2022 15:03:04 +0000
Message-ID: <177272.rc979418707@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979418707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -108,21 +108,57 @@ let
> [...]
>      };
> 
> +    traceIgnoredWarnings = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to print all ignored warnings during evaluation with `builtins.trace`. This allows you to
> +        not forget about them but without braking evaluation.

```suggestion
        not forget about them but without breaking evaluation.
```
