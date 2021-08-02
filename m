From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of pdp11 cross-compile
Date: Mon, 02 Aug 2021 06:21:52 +0000
Message-ID: <131332.c890755251@nixpkgs.nixlore.dev>
In-Reply-To: <131332@nixpkgs.nixlore.dev>
References: <131332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131332#issuecomment-890755251
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix develop --impure --expr 'with import ./. { crossSystem = { config = "pdp11-aout"; }; }; hello'
error: Unknown libc native/impure
(use '--show-trace' to show detailed location information)
```
