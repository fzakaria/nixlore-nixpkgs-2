From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sat, 17 Sep 2022 21:44:29 +0000
Message-ID: <191560.c1250145042@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#issuecomment-1250145042
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 191560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- kluctl

Fails with:
```
       > unpacking sources
       > unpacking source archive /nix/store/hafx7qvlvd0kb3xxrlw2rm4h18h9fh4h-source
       > source root is source
       > patching sources
       > configuring
       > building
       > /nix/store/cjl2qfa8h01l0qk1748ynbhwi1zv8vf6-stdenv-linux/setup: line 87: cd: vendor/github.com/kluctl/go-embed-python/python/internal/data/linux-amd64/bin: No such file or directory
```
