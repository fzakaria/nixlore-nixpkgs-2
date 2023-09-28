From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Thu, 28 Sep 2023 06:06:03 +0000
Message-ID: <251333.c1738525068@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#issuecomment-1738525068
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is, I can't find fasm there.

You should add an entry in `pkgs/top-level/python-packages.nix`:

```diff
+  fasm = callPackage ../development/python-modules/fasm { };
```
