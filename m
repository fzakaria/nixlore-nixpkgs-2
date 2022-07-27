From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms.nix: use "32" instead of "o32" for mips32 ABI
Date: Wed, 27 Jul 2022 18:13:06 +0000
Message-ID: <170736.c1197124147@nixpkgs.nixlore.dev>
In-Reply-To: <170736@nixpkgs.nixlore.dev>
References: <170736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170736#issuecomment-1197124147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think this might be more fallout from #168650 if~~ this works for you:

```
nix build -f . pkgsCross.mipsel-linux-gnu.stdenvBootstrapTools.build
```

That's what I was testing with.

Once my build gets caught up I'll check, and make sure that #183072 fixes it. (Edit: this is unrelated to #168650 / #183072)
