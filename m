From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.3.1 -> 1.4.0
Date: Sat, 16 Oct 2021 05:35:16 +0000
Message-ID: <141782.c944860775@nixpkgs.nixlore.dev>
In-Reply-To: <141782@nixpkgs.nixlore.dev>
References: <141782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141782#issuecomment-944860775
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tlp failed to start after this update:

```
Oct 16 07:19:49 x1 tlp[73944]: Setting battery charge thresholds.../nix/store/5i4gdxvfda78rjivmjh35jy9j36m4jx5-tlp-1.4.0/share/tlp/tlp-func-base: line 529: /nix/store/5i4gdxvfda78rjivmjh35jy9j36m4jx5-tlp-1.4.0/usr/share/tlp/bat.d/[0-9][0-9]*[a-z]: No such file or directory
```

Any ideas ? Thanks
