From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 8 -> 11
Date: Sun, 30 Jan 2022 16:25:33 +0000
Message-ID: <157413.c1025178699@nixpkgs.nixlore.dev>
In-Reply-To: <157413@nixpkgs.nixlore.dev>
References: <157413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157413#issuecomment-1025178699
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No that's not the error. Much higher up:

```
/nix/store/xcy53qbjynin70g46w1nx011gr7jw8l1-stdenv-linux/setup: line 1352: pushd: test/simple-memory-corruption: No such file or directory
builder for '/nix/store/jdlv610jkjqx6p4lnlgzrrg36hdgrbk0-graphene-hardened-malloc-11-ld-preload-tests.drv' failed with exit code 1
```
