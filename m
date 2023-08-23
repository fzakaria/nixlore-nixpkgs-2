From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Wed, 23 Aug 2023 22:26:59 +0000
Message-ID: <250615.r1592496318@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#pullrequestreview-1592496318
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the commit message, I don't think `cargo-auditable: respect user's choices` is descriptive enough. For my suggested solution, it should probably be something like `cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is broken`.

And for the rest of the commit message, it should be `cargo-auditable` instead of `cargo-audit`, and I assume you mean `buildRustPackage` instead of `buildRustCrate`?
