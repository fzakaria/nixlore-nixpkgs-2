From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree(fix): repair makeFlags to properly reference available C compiler (nixos-unstable fix)
Date: Tue, 16 Nov 2021 11:38:34 +0000
Message-ID: <146227.c970186598@nixpkgs.nixlore.dev>
In-Reply-To: <146227@nixpkgs.nixlore.dev>
References: <146227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146227#issuecomment-970186598
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` is automatically advanced, as soon as CI has run through. Better to not commit manually to that, especially in an incompatible way.

I've been running with commits from master cherry-picked onto unstable, for the time being.

Is there any way to get fixes expedited? @SuperSandro2000 

```
561e104523c tree: fix build on darwin/others
aefa8fc459f tree: fix cross-compile
265bc1a05d2 tree: fix package
```
