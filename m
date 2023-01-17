From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.nbxmpp:_4.0.0_=E2=86=92_4.0.1;_g?= =?utf-8?q?ajim:_1.6.0_=E2=86=92_1.6.1?=
Date: Tue, 17 Jan 2023 21:48:52 +0000
Message-ID: <211204.c1386109187@nixpkgs.nixlore.dev>
In-Reply-To: <211204@nixpkgs.nixlore.dev>
References: <211204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211204#issuecomment-1386109187
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry I'm going to revert this change, something seems to be broken:
```
[nix-shell:~/.cache/nixpkgs-review/pr-211204-1]$ ./results/gajim/bin/gajim
Gajim needs pycairo to run. Quitting… (Error: No module named 'cairo._cairo')
```
