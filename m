From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Wed, 23 Aug 2023 19:57:30 +0000
Message-ID: <250615.c1690554605@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#issuecomment-1690554605
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `cargo`'s `auditable` option is only about whether `cargo` itself is auditable
> 
> So where is the master switch to disable "audit" everywhere, including packages like `librsvg` that don't use `buildRustPackage`?

You can overlay `cargo-auditable-cargo-wrapper` to just `cargo`, and maybe also `buildRustPackage`
