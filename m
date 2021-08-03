From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils-unwrapped: expose if built with ld.gold
Date: Tue, 03 Aug 2021 21:18:29 +0000
Message-ID: <132538.c892173213@nixpkgs.nixlore.dev>
In-Reply-To: <132538@nixpkgs.nixlore.dev>
References: <132538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132538#issuecomment-892173213
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do `8.6.5-binary.nix` & `8.10.2-binary.nix` not need this?

No, I don't think we can influence the linker they use anyways. I assume they always call plain `ld`.
