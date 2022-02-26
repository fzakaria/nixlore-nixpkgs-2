From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Sat, 26 Feb 2022 07:18:04 +0000
Message-ID: <161585.c1051739666@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1051739666
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you tried a few different permutations for invoking things, but you got the attribute wrong:
```
$ nix run github:peterhoeg/nixpkgs/f/pwgen_secure#pwgen-secure w
sun-up hand-lopped Tishri ...
```
