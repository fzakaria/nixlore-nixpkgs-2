From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: add updateScript
Date: Mon, 16 Aug 2021 15:18:17 +0000
Message-ID: <134269.c899595235@nixpkgs.nixlore.dev>
In-Reply-To: <134269@nixpkgs.nixlore.dev>
References: <134269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134269#issuecomment-899595235
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run it with
`nix-shell maintainers/scripts/update.nix --argstr package erlang-ls`
and it didn't like it so much
```
Going to be running update for following packages:
 - erlang-ls-0.18.0

Press Enter key to continue...

Running update for:
 - erlang-ls-0.18.0: UPDATING ...
 - erlang-ls-0.18.0: ERROR

--- SHOWING ERROR LOG FOR erlang-ls-0.18.0 ----------------------

error: undefined variable 'rebar3WithPlugins'

       at «string»:1:175:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (common-updater-scripts) (coreutils) (git) (gnused) (gnutar) (gzip) (rebar3WithPlugins { globalPlugins = [ beamPackages.rebar3-nix ]; }) ]; } ""
             |                                                                                                                                                                               ^
(use '--show-trace' to show detailed location information)


--- SHOWING ERROR LOG FOR erlang-ls-0.18.0 ----------------------
```
perhaps there is another way to run it ?
