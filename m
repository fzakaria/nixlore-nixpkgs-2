From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix cargoSha256/cargoHash
Date: Sun, 16 May 2021 17:22:55 +0000
Message-ID: <122016.c841847863@nixpkgs.nixlore.dev>
In-Reply-To: <122016@nixpkgs.nixlore.dev>
References: <122016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122016#issuecomment-841847863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I take it that you didn't check expressions using `cargoDeps = rustPlatform.fetchCargoTarball { hash/sha256 = ... }`.
