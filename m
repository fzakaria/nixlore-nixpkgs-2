From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translate-shell: added missing (runtime) dependency on hexdump
Date: Tue, 23 Nov 2021 21:11:18 +0000
Message-ID: <146322.c977172092@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322#issuecomment-977172092
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on master (89b869ac0b2d8aa28f4971dc9bba755e29ad25ee):
```
❯ git rev-parse @
89b869ac0b2d8aa28f4971dc9bba755e29ad25ee
❯ nix-build -A translate-shell
/nix/store/gcgpvva4kahyvc1zgs2vimnzqsqrnn4s-translate-shell-0.9.6.12
❯ result/bin/trans -s en -t pl "hello world"
hello world

Witaj świecie

Translations of hello world
[ English -> Polski ]

hello world
    Witaj świecie, czeŚć Świecie, cześć świecie!
```
