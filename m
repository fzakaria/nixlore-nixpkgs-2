From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update Haskell package set to Stackage Nightly 2021-01-02 (plus other fixes)
Date: Fri, 08 Jan 2021 14:37:16 +0000
Message-ID: <108252.c756787832@nixpkgs.nixlore.dev>
In-Reply-To: <108252@nixpkgs.nixlore.dev>
References: <108252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108252#issuecomment-756787832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn, it appears that `hls-explicit-imports-plugin` won't compile:

~~~
Preprocessing library for hls-explicit-imports-plugin-0.1.0.0..
Building library for hls-explicit-imports-plugin-0.1.0.0..
[1 of 1] Compiling Ide.Plugin.ExplicitImports ( src/Ide/Plugin/ExplicitImports.hs, dist/build/Ide/Plugin/ExplicitImports.o, dist/build/Ide/Plugin/ExplicitImports.dyn_o )

src/Ide/Plugin/ExplicitImports.hs:32:1: error:
    Could not find module ‘Ide.Plugin’
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
32 | import Ide.Plugin
   | ^^^^^^^^^^^^^^^^^
~~~

If you have the chance to take a look, then that would be very much appreciated. If all else fails, I'll try to fix the error later tonight during the livestream.
