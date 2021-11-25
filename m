From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-10-25 -> 2021-11-29
Date: Thu, 25 Nov 2021 17:10:15 +0000
Message-ID: <147373.r816188348@nixpkgs.nixlore.dev>
In-Reply-To: <147373@nixpkgs.nixlore.dev>
References: <147373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147373#pullrequestreview-816188348
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please also update `meta.description` and `meta.homepage`?
```
description = "A modular compiler frontend for the Rust language";
homepage = "https://rust-analyzer.github.io";
```
It builds and works in vscode though.
Result of `nixpkgs-review pr 147373` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- rust-analyzer
- rust-analyzer-unwrapped
- vscode-extensions.matklad.rust-analyzer
