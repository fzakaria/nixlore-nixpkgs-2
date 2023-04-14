From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 16:37:00 +0000
Message-ID: <212795.c1508933358@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#issuecomment-1508933358
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And these are not rust version dependent?

On Fri, 14 Apr 2023, 18:18 Artturi, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/interpreters/python/hooks/default.nix
> <https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1167040449>:
>
> > @@ -160,6 +160,20 @@ in {
>        };
>      } ./setuptools-check-hook.sh) {};
>
> +    setuptoolsRustBuildHook = callPackage ({ makePythonHook, setuptools-rust, rust }:
>
> doesn't seem like a issue here, it's just using rust for the functions
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1167040449>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQHZ3YZLH7LCXWTB7P5T2DXBF2GHANCNFSM6AAAAAAUHUUKXQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
