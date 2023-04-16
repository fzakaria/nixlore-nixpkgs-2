From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: allow overriding source with hadrian
Date: Sun, 16 Apr 2023 09:56:07 +0000
Message-ID: <226200.r1386797504@nixpkgs.nixlore.dev>
In-Reply-To: <226200@nixpkgs.nixlore.dev>
References: <226200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226200#pullrequestreview-1386797504
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay the argument default does not work sadly, since we have `pkgs.src` which is passed in by `callPackage`. Not sure how to best fix this at the moment…

```
unpacking sources
unpacking source archive /nix/store/56321rcxigd7ad6q1i7lixkdq3804y1f-src-1.31
source root is src-1.31
find: ‘src-1.31/hadrian’: No such file or directory
chmod: cannot access 'src-1.31/hadrian': No such file or directory
```
