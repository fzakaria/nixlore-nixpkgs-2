From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaLaTeX luaotfload fails to find a font
Date: Wed, 30 Apr 2025 21:47:27 +0000
Message-ID: <180639.c2843365588@nixpkgs.nixlore.dev>
In-Reply-To: <180639@nixpkgs.nixlore.dev>
References: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639#issuecomment-2843365588
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try adding `export HOME=$(mktemp -d)`.
> 
> I'm not sure if it would be feasible to have those caches pre-populated. /cc [@xworld21](https://github.com/xworld21)

I figured out that also `export TEXMFVAR=$(mktemp -d)` solves this issue. Not having to override `HOME` is especially helpful for devshells.
