From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] macvim: 8.2.539 -> 8.2.1719
Date: Tue, 29 Sep 2020 21:22:31 +0000
Message-ID: <99117.c700998348@nixpkgs.nixlore.dev>
In-Reply-To: <99117@nixpkgs.nixlore.dev>
References: <99117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99117#issuecomment-700998348
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ofborg is just really slow right now for darwin, the original PR took a while for its checks to populate too.

Anyway `nix-review` builds it just fine

```
2 packages updated:
macvim (8.2.539 → 8.2.1719) vimacs (8.2.539 → 8.2.1719)

https://github.com/NixOS/nixpkgs/pull/99117
2 packages built:
macvim vimacs
```

I didn't even know about `vimacs` 😅 I also tested the scripting language integration and it works (e.g. `:perl print "hi"` works correctly). And `vimacs` runs, though I don't know how to use emacs.
