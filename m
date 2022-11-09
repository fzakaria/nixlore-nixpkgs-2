From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Wed, 09 Nov 2022 16:30:26 +0000
Message-ID: <199664.c1309022357@nixpkgs.nixlore.dev>
In-Reply-To: <199664@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#issuecomment-1309022357
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @oxalica , off topic, thank you for all the work on rust in nix, on NixCon I heard about nocargo project which is awesome!

About the llvm compatibility, rust 1.65 should work on >=LLVM13, if I'm not mistaken rust upstream is not doing extensive testing on older LLVM versions, in past mismatched LLVM versions between nix and upstream caused some strange build and runtime issues in our monorepo which contains workspace with 80+ crates. That's the only argument I can provide, but sure LLVM14 should work just fine, maybe we can update afterwards.
