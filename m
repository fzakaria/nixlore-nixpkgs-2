From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 rebuild fails, manual-combined.drv' failed with exit code 3
Date: Wed, 09 Sep 2020 16:40:18 +0000
Message-ID: <97533.c689681354@nixpkgs.nixlore.dev>
In-Reply-To: <97533@nixpkgs.nixlore.dev>
References: <97533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97533#issuecomment-689681354
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to disable the manual, but still get the error:

```
  # broken
  documentation.enable = false;
  documentation.nixos.enable = false;
  documentation.man.enable = false;
  documentation.info.enable = false;
  documentation.doc.enable = false;
```

```
these derivations will be built:
...
  /nix/store/121xj97np7angmv75lj2gfmvz82q2gd3-link-units.drv
  /nix/store/l5af1qhydy6v11pnasmyw0703r6v3h4w-manual-combined.drv
  /nix/store/ynwxrgbkfrf93g1fbq0hk05fm8djrpl4-manual-olinkdb.drv
  /nix/store/mhqpqw81n2v23i1pdvmc0884ys1hckln-man-pages.drv
```
