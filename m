From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cargoHash in buildRustPackage crates with SRI hashes
Date: Sat, 02 Jan 2021 09:29:11 +0000
Message-ID: <108121.c753451900@nixpkgs.nixlore.dev>
In-Reply-To: <108121@nixpkgs.nixlore.dev>
References: <108121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108121#issuecomment-753451900
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you forgot to commit something?

I don't think so? Like the description says, this commit changes derivations that use `cargoSha256` with an SRI hash to use `cargoHash`. See #103118. This should have no side effects (rebuilds).
