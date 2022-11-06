From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: 1.17 -> 1.20
Date: Sun, 06 Nov 2022 20:15:32 +0000
Message-ID: <184813.r1169646668@nixpkgs.nixlore.dev>
In-Reply-To: <184813@nixpkgs.nixlore.dev>
References: <184813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184813#pullrequestreview-1169646668
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[nix-shell:~/.cache/nixpkgs-review/pr-184813]$ ./results/squeekboard/bin/squeekboard-entry
Traceback (most recent call last):
  File "/nix/store/bawdp51jgbvq057ci35gzm1kyi8m78k0-squeekboard-1.20.0/bin/.squeekboard-entry-wrapped", line 3, in <module>
    import gi
ModuleNotFoundError: No module named 'gi'
```
adding gobject-introspection to nativeBuildInputs should fix this
