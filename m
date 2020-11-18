From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Wed, 18 Nov 2020 21:05:03 +0000
Message-ID: <104201.rc526419568@nixpkgs.nixlore.dev>
In-Reply-To: <104201.rc526390413@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev> <104201.rc526390413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#discussion_r526419568
X-GitHub-Login: Ericson2314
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

Oh oops, sorry. I used to have that. Will fix.
