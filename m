From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: 027fq67 -> 15hyscf
Date: Wed, 16 Dec 2020 16:12:40 +0000
Message-ID: <106705.c746555665@nixpkgs.nixlore.dev>
In-Reply-To: <106705@nixpkgs.nixlore.dev>
References: <106705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106705#issuecomment-746555665
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess it needs a newer hie-bios?

On Wed, Dec 16, 2020, 11:38 PM maralorn <notifications@github.com> wrote:

> Building library for haskell-language-server-0.6.0.0..
>
> [1 of 4] Compiling Paths_haskell_language_server ( dist/build/autogen/Paths_haskell_language_server.hs, dist/build/Paths_haskell_language_server.o, dist/build/Paths_haskell_language_server.dyn_o )
>
> [2 of 4] Compiling Ide.Version      ( src/Ide/Version.hs, dist/build/Ide/Version.o, dist/build/Ide/Version.dyn_o )
>
> [3 of 4] Compiling Ide.Arguments    ( src/Ide/Arguments.hs, dist/build/Ide/Arguments.o, dist/build/Ide/Arguments.dyn_o )
>
> [4 of 4] Compiling Ide.Main         ( src/Ide/Main.hs, dist/build/Ide/Main.o, dist/build/Ide/Main.dyn_o )
>
>
>
> src/Ide/Main.hs:161:25: error:
>
>     Ambiguous occurrence ‘findCradle’
>
>     It could refer to
>
>        either ‘Development.IDE.Session.findCradle’,
>
>               imported from ‘Development.IDE.Session’ at src/Ide/Main.hs:37:1-30
>
>            or ‘HIE.Bios.Cradle.findCradle’,
>
>               imported from ‘HIE.Bios.Cradle’ at src/Ide/Main.hs:42:1-22
>
>     |
>
> 161 |         cradles <- mapM findCradle files
>
>     |                         ^^^^^^^^^^
>
>
>
> builder for '/nix/store/dws54bzzjpbn5vk1g5njkpdk0ymsvwqj-haskell-language-server-0.6.0.0.drv' failed with exit code 1
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/106705#issuecomment-746492426>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXEYHMQN2FI75VNP55DSVDH73ANCNFSM4UXUBHDQ>
> .
>
