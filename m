From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 2.16.32
Date: Sat, 09 Apr 2022 03:20:33 +0000
Message-ID: <145678.c1093634068@nixpkgs.nixlore.dev>
In-Reply-To: <145678@nixpkgs.nixlore.dev>
References: <145678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145678#issuecomment-1093634068
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build anymore:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#beeper
error: hash mismatch in fixed-output derivation '/nix/store/da95805pdw8yz5hpv6ypzzx4ggi3xkcf-x64.drv':
         specified: sha256-YkvRsdiKgm9hlcepzuSiOi3B7yV0cgeCodmACKfZbAk=
            got:    sha256-6LILKK6YsmwVn0RAHbZqOfBs5GYHE1u/3CiCX/66u2o=
error: 1 dependencies of derivation '/nix/store/bzhbyq73sd2rphdp8mvxmspfzlf6cbp5-beeper-extracted.drv' failed to build
error: error: 1 dependencies of derivation '/nix/store/9crvqg7b1dzx069b5zqifyii3na0dg9c-beeper.drv' failed to build
```
