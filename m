From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Fri, 18 Dec 2020 22:53:32 +0000
Message-ID: <107126.c748357727@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-748357727
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64-linux

these packages do not seem to be in the current jobset of hydra:

```
$ hydra-check --channel master  aliza --url  
https://hydra.nixos.org/job/nixpkgs/trunk/aliza.x86_64-linux
```
haven't checked why though?
