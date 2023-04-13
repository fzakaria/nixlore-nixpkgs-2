From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/default.nix: make the manual build on more than one core
Date: Thu, 13 Apr 2023 16:21:07 +0000
Message-ID: <225921.c1507247047@nixpkgs.nixlore.dev>
In-Reply-To: <225921@nixpkgs.nixlore.dev>
References: <225921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225921#issuecomment-1507247047
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't test

(before and after this pr)

`nix build ".#htmlDocs.nixpkgsManual"`

```
nixpkgs-manual> cp -r doc-support/result/highlightjs/highlight.pack.js highlightjs/
nixpkgs-manual> cp: cannot stat 'doc-support/result/highlightjs/highlight.pack.js': No such file or directory
```
