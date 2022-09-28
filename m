From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 07:12:12 +0000
Message-ID: <193284.c1260483630@nixpkgs.nixlore.dev>
In-Reply-To: <193284@nixpkgs.nixlore.dev>
References: <193284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284#issuecomment-1260483630
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave it a spin on my aarch64-darwin machine just for fun and the whole thing just kind of explodes violently. I suspect that isn't related to this changeset, but the previous version of the package predates aarch64-darwin so I guess we'll never know for sure.

```
[nix-shell:~/src/nixpkgs]$ pysol.py
Trace/BPT trap: 5

[nix-shell:~/src/nixpkgs]$ pysol.py
Segmentation fault: 11

[nix-shell:~/src/nixpkgs]$ pysol.py
Segmentation fault: 11

[nix-shell:~/src/nixpkgs]$ pysol.py
Bus error: 10
```
