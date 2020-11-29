From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cached-nix-shell: 0.1.3 -> 0.1.4
Date: Sun, 29 Nov 2020 05:20:25 +0000
Message-ID: <94567.r540448391@nixpkgs.nixlore.dev>
In-Reply-To: <94567@nixpkgs.nixlore.dev>
References: <94567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94567#pullrequestreview-540448391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Output looks good:

```
tree results/cached-nix-shell/
 cached-nix-shell
├──  bin
│  └──  cached-nix-shell
├──  lib
│  └──  trace-nix.so
├──  libexec
│  └──  cached-nix-shell
│     └──  nix-shell ⇒ ../../bin/cached-nix-shell
├──  share
│  ├──  cached-nix-shell
│  │  └──  rcfile.sh
│  └──  man
│     └──  man1
│        └──  cached-nix-shell.1.gz
└──  var
   └──  empty
```

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
