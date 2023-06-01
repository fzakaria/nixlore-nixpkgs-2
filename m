From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.21 -> 0.21.1
Date: Thu, 01 Jun 2023 15:13:41 +0000
Message-ID: <234714.c1572245401@nixpkgs.nixlore.dev>
In-Reply-To: <234714@nixpkgs.nixlore.dev>
References: <234714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234714#issuecomment-1572245401
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the sources did change another time, so currently staging fails to build:

```
error: hash mismatch in fixed-output derivation '/nix/store/2c90gp52cvdprpj314d86qii9qil4fkb-gettext-0.21.1.tar.gz.drv':
         specified: sha256-6MNlDh2M7odcTzVWQjgsHfgwWL1aEe6FVcDPJ21kbUU=
            got:    sha256-97ddKLyBBjjVpNWg633BaeMOQwv3nxwH+YUTOpmX3tA=
```

I opened https://github.com/NixOS/nixpkgs/pull/235398 to unbreak staging for now.

@RaitoBezarius not sure if this ended up in 23.05 too, just wanted to make sure it's on your radar as well :-)
