From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Fri, 03 Nov 2023 23:40:18 +0000
Message-ID: <243023.c1793243703@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1793243703
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure of `tests.trivial-builders.writeTextFile` on Darwin and `tests.trivial-builders.writeShellApplication` on `aarch64-linux` are caused by 3600-second time out.

```
error: building of '/nix/store/cjr6qqk9q4a91l9v3866p5ixxa9igzil-llvm-16.0.6.drv!dev' from .drv file timed out after 3600 seconds
```
