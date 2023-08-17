From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdoc: 0.14.0 -> 0.15.0
Date: Thu, 17 Aug 2023 16:51:48 +0000
Message-ID: <249362.r1583046012@nixpkgs.nixlore.dev>
In-Reply-To: <249362@nixpkgs.nixlore.dev>
References: <249362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249362#pullrequestreview-1583046012
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested the cli works
```
$ nix run github:r-ryantm/nixpkgs/auto-update/mmdoc#mmdoc mmdoc doc out

$ nix run github:r-ryantm/nixpkgs/auto-update/mmdoc#mmdoc -- --version
mmdoc version 0.15.0 - minimal markdown documentation

mmdoc PROJECT-NAME SRC OUT

options:
-h, --help                show help
-v, --version             show version

PROJECT-NAME is the name of the project the documentation is generated for.

SRC a directory containing Markdown files; a file called toc.md at the top level
is required.

OUT a directory where the documentation is written to.
```

Reviewed-by: ryantm <ryantm@users.noreply.github.com>
