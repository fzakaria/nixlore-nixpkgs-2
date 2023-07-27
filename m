From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Thu, 27 Jul 2023 16:34:39 +0000
Message-ID: <245730.c1653966260@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1653966260
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce (on NixOS/GNOME):

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A bitscope.meter && ./result/bin/bitscope-meter-2.0.FK22G
/nix/store/qznfhzfbdvw73wly3n4x0xxz1bhf64zv-bitscope-meter-2.0.FK22G
[...opens GUI just fine and no error from bwrap...]
```

This is on nixpkgs-unstable @ db8672b8d0a2593c2405aed0c1dfa64b2a2f428f. I also tested the reported rev (ef99fa5) and it works for me too.
