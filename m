From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Sun, 22 Oct 2023 17:54:46 +0000
Message-ID: <259529.c1774157556@nixpkgs.nixlore.dev>
In-Reply-To: <259529@nixpkgs.nixlore.dev>
References: <259529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259529#issuecomment-1774157556
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't know about that at the time. I will fix it.

On Sat, Oct 21, 2023, 7:43 AM Arne Keller ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/cruft/default.nix
> <https://github.com/NixOS/nixpkgs/pull/259529#discussion_r1367740235>:
>
> > @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchPypi, poetry-core
> +, click, cookiecutter, gitpython, importlib-metadata, toml, typer
> +}:
> +
> +buildPythonPackage rec {
>
> Why not buildPythonApplication?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/259529#pullrequestreview-1691269359>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAAJRWT73LIWOZTFAYB75TYAPNSZAVCNFSM6AAAAAA5WW6O76VHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTMOJRGI3DSMZVHE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
