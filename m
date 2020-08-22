From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sat, 22 Aug 2020 03:39:25 +0000
Message-ID: <95854.c678588175@nixpkgs.nixlore.dev>
In-Reply-To: <95854@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#issuecomment-678588175
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone understand the ofborg error? I can happily evaluate the same thing:

```
nix-instantiate  . -A matrix-appservice-irc.meta.passthru.tests.matrix-appservice-irc
```
