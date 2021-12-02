From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: use sh instead of /bin/sh by default
Date: Thu, 02 Dec 2021 18:08:06 +0000
Message-ID: <120501.c984871829@nixpkgs.nixlore.dev>
In-Reply-To: <120501@nixpkgs.nixlore.dev>
References: <120501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120501#issuecomment-984871829
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rare and confusing fallout of it is `cosmopolitan`:

```
       $ nix build -f. cosmopolitan -L
       ....
       > make: /bin/sh: Argument list too long
       > make: *** [build/rules.mk:39: o//cosmopolitan.a] Error 127
```
