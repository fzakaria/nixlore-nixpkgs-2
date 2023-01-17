From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.67.0 -> 0.67.1
Date: Tue, 17 Jan 2023 11:03:44 +0000
Message-ID: <210355.c1385254797@nixpkgs.nixlore.dev>
In-Reply-To: <210355@nixpkgs.nixlore.dev>
References: <210355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210355#issuecomment-1385254797
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we backport this to 22.11?

Upstream change the v0.67.0 tag, which cause builds to fail on 22.11 as src now expects a different hash.  

```
error: hash mismatch in fixed-output derivation '/nix/store/r2l8y29k4zfh4dl4ylzxgn55ls540gwk-source.drv':
         specified: sha256-l7EJkmH/ctP8P937bV5gUqmeKeuH2mjby7Mj/USaCcA=
            got:    sha256-gMWHTHtHPPCCi8u/7ARhMlhdQQC6OwRkxvonVRpzQ6s=
```
