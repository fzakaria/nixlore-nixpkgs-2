From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recompute all cargoSha256/cargoHash
Date: Fri, 07 May 2021 08:32:47 +0000
Message-ID: <121994.c834172657@nixpkgs.nixlore.dev>
In-Reply-To: <121994@nixpkgs.nixlore.dev>
References: <121994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121994#issuecomment-834172657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we apply the patch from https://github.com/rust-lang/cargo/pull/9131 to our cargo?
EDIT: I misread it. We have 1.51.0, but some hashes were computed with 1.50.0.
