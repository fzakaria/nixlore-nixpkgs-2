From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libhwy: fix build
Date: Mon, 08 May 2023 21:06:17 +0000
Message-ID: <230761.c1539050631@nixpkgs.nixlore.dev>
In-Reply-To: <230761@nixpkgs.nixlore.dev>
References: <230761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230761#issuecomment-1539050631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> pkgsCross.aarch64-multiplatform.stdenv.hostPlatform.extensions.library
".so"
```

It was a more recent addition — you weren't checking an older Nixpkgs, were you?
