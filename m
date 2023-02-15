From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2023-01-30 -> 2023-02-06
Date: Wed, 15 Feb 2023 03:28:00 +0000
Message-ID: <215923.r1298742715@nixpkgs.nixlore.dev>
In-Reply-To: <215923@nixpkgs.nixlore.dev>
References: <215923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215923#pullrequestreview-1298742715
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This builds on x86-64 on NixOS 22.05 (with a mix of later packages).

I checked that it launched and did basic I/O, but didn't test it as a LSP server:
```sh
$ rust-analyzer --version
rust-analyzer 2023-02-06
$ rust-analyzer

```

Reviewed-by: teor2345 <teor2345@users.noreply.github.com>
