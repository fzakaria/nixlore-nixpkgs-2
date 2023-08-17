From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to cross-compile with buildRustPackage from macOS fails.
Date: Thu, 17 Aug 2023 15:37:57 +0000
Message-ID: <249679.c1682501556@nixpkgs.nixlore.dev>
In-Reply-To: <249679@nixpkgs.nixlore.dev>
References: <249679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249679#issuecomment-1682501556
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would honestly prefer being able to just use `buildRustPackage` with `pkgsCross`, it just doesn't seem to work for me right now, as noted above.
Since creating the issue I've also tried `cargo2nix` and `crane` and have run into similar but different problems.

Cargo2nix works on a project without dependencies, but when trying to build the project I was originally trying to build, it fails on building `memchr` because it can't find `iconv`

crane fails with `ld: unknown option: --as-needed`

[here](https://gist.github.com/peacememories/b9f3efd586b4bfdb2ae22fd9aab4fa58) are my current notes on this. They're a bit sparse, I know 😅
