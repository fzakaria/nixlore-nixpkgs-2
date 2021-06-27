From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sun, 27 Jun 2021 15:35:08 +0000
Message-ID: <127736.c869182383@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-869182383
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The astute observer will have remarked upon missing double quotes in the previous suggestion.

Here is the next error
```
         export NIX_CFLAGS_COMPILE${role_post}+=" -isystem $1/include"
                 ^~~~~~~~~~~~~~~~~~
/nix/store/sl1hh8zcx496w0kf39mwdla63lp65zwm-bootstrap-stage0-clang-wrapper-7.1.0/nix-support/setup-hook:143: fatal: Invalid variable name 'NIX_CFLAGS_COMPILE+= -isystem /nix/store/s423q4a78w84dh9f0m4xsd2aq8pyhdl0-python3-minimal-3.8.9/include'
  source $stdenv/setup
```
