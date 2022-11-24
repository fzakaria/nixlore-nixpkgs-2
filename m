From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: fix build
Date: Thu, 24 Nov 2022 04:46:29 +0000
Message-ID: <202356.c1325952346@nixpkgs.nixlore.dev>
In-Reply-To: <202356@nixpkgs.nixlore.dev>
References: <202356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202356#issuecomment-1325952346
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean the different values for `sha256`and `hash`:
This is simply a different encoding. The `sha256` was in base32, the `hash` is in base64:
```
nix hash to-base32 sha256-ejyIIBqlRIH5OZRlYVy+e5rs6AgUlqbQKHt8uOIy9Ec=
0izl6bibhz3v538ad5hl13lfr6kvprf62rcl77wq2i5538h8hg3s
```
