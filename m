From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: use viceroy from nix
Date: Wed, 08 Mar 2023 18:31:20 +0000
Message-ID: <220060.c1460663180@nixpkgs.nixlore.dev>
In-Reply-To: <220060@nixpkgs.nixlore.dev>
References: <220060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220060#issuecomment-1460663180
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now working as expected:

```
❯ nix run ~/projects/NixOS/nixpkgs#fastly -- compute serve
warning: Git tree '/home/ereslibre/projects/NixOS/nixpkgs' is dirty
✓ Verifying package manifest
✓ Identifying package name
✓ Identifying toolchain
✓ Running [scripts.build]
✓ Creating package archive

SUCCESS: Built package (pkg/sometest.tar.gz)

✓ Running local server

INFO: Command output:
--------------------------------------------------------------------------------
2023-03-08T18:30:39.304714Z  WARN no backend definitions found in /home/ereslibre/sometest/fastly.toml
2023-03-08T18:30:39.304766Z  INFO Listening on http://127.0.0.1:7676
```

cc/ @nomeata

Big thanks to @Integralist for the super speedy response!
