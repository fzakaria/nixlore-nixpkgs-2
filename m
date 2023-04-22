From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Sat, 22 Apr 2023 18:04:07 +0000
Message-ID: <214720.c1518718627@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1518718627
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed `doCheck=isDarwin`.
On my aarch64-linux tests fails in build but passes in nix-shell so I guess it some env problem, not a broken build.

```
[nix-shell:~/nixpkgs/ruff_lsp-0.0.24]$ unittestCheckPhase 
Executing unittestCheckPhase
..
----------------------------------------------------------------------
Ran 2 tests in 0.516s

OK
Finished executing unittestCheckPhase
```
