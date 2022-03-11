From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumping package version to 1.23.0
Date: Fri, 11 Mar 2022 19:08:50 +0000
Message-ID: <163689.c1065410614@nixpkgs.nixlore.dev>
In-Reply-To: <163689@nixpkgs.nixlore.dev>
References: <163689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163689#issuecomment-1065410614
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem.

The local build uses the old version sources (if already fetched and checksums match).
`ldflags` are overwriting the version and this might be confusing.

You can also use `lib.fakeSha256` in `sha256` and ` vendorSha256` invocations or nix-prefetch tooling to get to new checksums. Or use tooling for updating like `nix-update`.
