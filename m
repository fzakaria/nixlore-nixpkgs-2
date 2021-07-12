From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 18:40:31 +0000
Message-ID: <129503.c878505845@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878505845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mozilla Firefox 90.0
derivation '/nix/store/4mr7clyq2hb0lsj1vw3bx960yw26bk09-firefox-unwrapped-90.0.drv' may not be deterministic: output '/nix/store/qlgyx58rjzk0z7milxw8010m34b2ixlw-firefox-unwrapped-90.0' differs
error: build of '/nix/store/4mr7clyq2hb0lsj1vw3bx960yw26bk09-firefox-unwrapped-90.0.drv' failed
```

FWIW: Firefox is not reproducible on x86_64 right now.
