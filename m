From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 09 Apr 2021 10:04:06 +0000
Message-ID: <113244.rc610506078@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r610506078
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,222 @@
> [...]
> +    };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.git;
> +      example = literalExample "pkgs.gitFull";
> +      description = ''
> +        Git pacakge for git.sr.ht. This can help silence collisions.

```suggestion
        Git package for git.sr.ht. This can help silence collisions.
```
