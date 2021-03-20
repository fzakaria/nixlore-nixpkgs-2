From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sat, 20 Mar 2021 14:33:42 +0000
Message-ID: <114031.c803363688@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-803363688
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `branch`, `tag` or `rev` uniqueness requirement was added in cargo 1.50 (which was also part of this staging cycle, AFAICT): https://github.com/rust-lang/cargo/blob/master/CHANGELOG.md#cargo-150-2021-02-11
The tarball for 78.8.0 contains a compliant Cargo.toml, the tarball for 78.6.0 doesn't.
