From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Thu, 29 Apr 2021 21:30:58 +0000
Message-ID: <119640.c829609550@nixpkgs.nixlore.dev>
In-Reply-To: <119640@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#issuecomment-829609550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone should do a treewide check of cargoSha256/cargoHash to see if other derivations are affected.

This is already a quite common issue when packaging new rust programs that people get different hashes from ofborg due to using an older rust version.
