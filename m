From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] More efficient `formats.toml` using Rust and execline
Date: Sun, 13 Aug 2023 18:02:32 +0000
Message-ID: <248945.c1676425786@nixpkgs.nixlore.dev>
In-Reply-To: <248945@nixpkgs.nixlore.dev>
References: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945#issuecomment-1676425786
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah that sounds much better! As long as we can use maintained libraries to do the actual conversion (The toml and serde crates in this case) I'd totally approve of doing this. I don't want to invest more time into this, but feel free to make a PR with your suggestion, I can review and merge it.
