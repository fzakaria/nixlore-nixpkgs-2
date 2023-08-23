From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Wed, 23 Aug 2023 04:52:42 +0000
Message-ID: <250615.c1689278761@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#issuecomment-1689278761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cargo`'s `auditable` option is only about whether `cargo` itself is auditable

So where is the master switch to disable "audit" everywhere, including packages like `librsvg` that don't use `buildRustPackage`?
