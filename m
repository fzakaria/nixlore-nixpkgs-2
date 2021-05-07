From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix cargoSha256/cargoHash
Date: Fri, 07 May 2021 20:32:13 +0000
Message-ID: <122016.c834756154@nixpkgs.nixlore.dev>
In-Reply-To: <122016@nixpkgs.nixlore.dev>
References: <122016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122016#issuecomment-834756154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have rebuilt all `cargoDeps` after updating the hashes.

Sorry, I meant whether you tested packages that use `fetchCargoTarball` and thus don't set `cargoHash`.
