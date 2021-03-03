From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 04:39:58 +0000
Message-ID: <114510.c789423176@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789423176
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `pkgsStatic` already musl? I ask, but I know it is.

```
nix-repl> pkgsStatic.targetPlatform.isMusl
true
```

I'm not sure what the difference *should* be when comparing `pkgsMusl.pkgsStatic.*` vs. `pkgsStatic.*` *considering pkgsStatic is using musl*.

To me, it *feels* like `pkgsMusl.pkgsStatic` should be a no-op, but obviously (as I'm observing) it is not.
