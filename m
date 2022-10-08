From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update socket2 in (some) packages for Rust 1.64 compatibility
Date: Sat, 08 Oct 2022 01:00:04 +0000
Message-ID: <194845.c1272183616@nixpkgs.nixlore.dev>
In-Reply-To: <194845@nixpkgs.nixlore.dev>
References: <194845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194845#issuecomment-1272183616
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for review now. There are two remaining packages I can see are broken with this issue:

- `habit`: it feels like updating to a new version makes the most sense, but it isn't totally trivial
- `hydra-cli`: requires older version of `crate2nix` to generate its `Cargo.nix` that I can't get working

I'm not sure at this moment how much time I'll have to work on those, so I'd like to keep them separate from this.
