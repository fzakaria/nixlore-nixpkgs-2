From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:15:56 +0000
Message-ID: <221229.c1473997510@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1473997510
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we can use rustPlatform.{fetchCargoTarball,cargoSetupHook} to vendor it in a normal mkDerivation. This can hopefully get rid of all sub-derivations of buildRustPackage and fakeCargo

Thank you so much for that hint @oxalica!
Indeed, doing something like that worked and only required a few more patches.
I'm pretty optimistic upstream will take something like those patches too, so we can stop carrying em eventually.

That makes this derivation look quite a bit better
