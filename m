From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Wed, 18 Nov 2020 20:15:22 +0000
Message-ID: <104201.rc526390413@nixpkgs.nixlore.dev>
In-Reply-To: <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev> <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#discussion_r526390413
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -14,13 +14,61 @@ with pkgs;
> [...]
> +
> +            wrapPython
> +
> +            pythonPackages
> +
> +            recursivePthLoader
> +          ;
> +        })

we need to extend here with `packageOverrides` to not break compatibility
