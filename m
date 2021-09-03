From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: Fix cross compilation
Date: Fri, 03 Sep 2021 12:38:41 +0000
Message-ID: <136437.c912506388@nixpkgs.nixlore.dev>
In-Reply-To: <136437@nixpkgs.nixlore.dev>
References: <136437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136437#issuecomment-912506388
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais it failed with
```
error: libselinux.so.1 uses VFP register arguments, /nix/store/[...]/lib/libnbcompat.a(strncasecmp.o) does not
```
So while we are cross compiling it, I guess float-abi got overridden somehow?
