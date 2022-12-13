From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 13 Dec 2022 16:20:46 +0000
Message-ID: <175649.c1348971082@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1348971082
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed fix: use `__env` instead of `env` since this is an internal thing. (If Nix doesn't pass along `__`-prefixed variables, then use `structured_env` or whatever)

this isn't a internal variable or a structured attrs specific thing so im leaving the name as env

> Or, probably better, just check that `env` is an associative array:

sounds good

> can we assume that?

adding `echo $BASH_VERSION` to setup.sh gives
```
bootstrap-stage0-glibc-bootstrap> 4.4.23(1)-release
```
