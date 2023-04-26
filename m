From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 26 Apr 2023 12:35:08 +0000
Message-ID: <223593.c1523345016@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1523345016
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now tried `(jetbrains.plugins.addPlugins jetbrains.pycharm-community [ "github-copilot" ])` and it installed fine for me.
Just with goland I had an error:

```
error: output '/nix/store/8gcs67h63zzivl3f61xqnsg0cmnz3w3z-goland-with-plugins-2023.1' is not allowed to refer to the following paths:
         /nix/store/cpkvghkpqfx291nkg922jv0n8pqg8qmp-goland-2023.1
error: 1 dependencies of derivation '/nix/store/vy135pp2ljyyc00kbjpxsdgc5bj1vc0x-goland-with-plugins-2023.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdc3iqvfsf9lylqg33srxnzal9mpv8ns-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cpzpbzw05i52xyzvnpbb12a4v084niwy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/axbxfi2lgqjxg9z3rs8psiirymggyvyc-nixos-system-eris-23.05pre476387.6c43a3495a1.drv' failed to build
make: *** [Makefile:2: rebuild] Error 1
```
