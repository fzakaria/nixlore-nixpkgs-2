From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Fri, 03 Sep 2021 22:02:54 +0000
Message-ID: <136453.c912833592@nixpkgs.nixlore.dev>
In-Reply-To: <136453@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#issuecomment-912833592
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds are failing with:

> /nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23/bin/bash: build-aux/list-dist-files.sh: /usr/bin/env: bad interpreter: No such file or directory

This is a hashbang `#!/usr/bin/env sh`. This script hasn't changed since the last release. Does `env` need to be added to dependencies somewhere now?
