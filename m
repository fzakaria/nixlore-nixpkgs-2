From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: 0.6.2 -> 0.7.0
Date: Mon, 10 Jul 2023 09:49:03 +0000
Message-ID: <242608.c1628612567@nixpkgs.nixlore.dev>
In-Reply-To: <242608@nixpkgs.nixlore.dev>
References: <242608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242608#issuecomment-1628612567
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aidalgol, thank for the review.
I am not sure if the upstream will keep supporting and maintaining the `0.6.x` version.

Updating the `sqlx-cli` might force the programmer update the crate `sqlx` in their Rust project.
However, nix users could override the `sqlx-cli` if they need to fix on a specific version (Ref: https://ryantm.github.io/nixpkgs/using/overrides/).
