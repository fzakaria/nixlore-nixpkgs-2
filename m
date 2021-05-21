From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Fri, 21 May 2021 06:13:37 +0000
Message-ID: <123298.c845683903@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-845683903
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks! I think I might be running into https://github.com/NixOS/nix/issues/4658 (I'm on Big Sur on nix 2.4pre20210503_6d2553a) so sandboxing is currently failing with:

```
❯ nix build ".#webkitgtk"
error: getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory
(use '--show-trace' to show detailed location information)
```

I'll try pulling the latest nix and see if it fixes the issue.
