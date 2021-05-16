From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix cargoSha256/cargoHash
Date: Sun, 16 May 2021 17:26:19 +0000
Message-ID: <122016.c841848303@nixpkgs.nixlore.dev>
In-Reply-To: <122016@nixpkgs.nixlore.dev>
References: <122016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122016#issuecomment-841848303
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I take it that you didn't check expressions using `cargoDeps = rustPlatform.fetchCargoTarball { hash/sha256 = ... }`.

No, that's still a todo, didn't have time to check these as well.
