From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gsd: 2.5.1 -> 2.5.2
Date: Mon, 18 Apr 2022 11:22:03 +0000
Message-ID: <168798.c1101325815@nixpkgs.nixlore.dev>
In-Reply-To: <168798@nixpkgs.nixlore.dev>
References: <168798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168798#issuecomment-1101325815
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine with Python 3.9:

```
[nix-shell:~/.cache/nixpkgs-review/pr-168798]$ ./results/python39Packages.gsd/bin/gsd
usage: gsd [-h] [--version] [--debug] {read} ...
```

Edit: on `master` it seems to work with Python 3.10 though.
