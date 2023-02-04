From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmodeler: 1.0.0-beta1 -> 1.0.0
Date: Sat, 04 Feb 2023 16:36:16 +0000
Message-ID: <213962.c1416795840@nixpkgs.nixlore.dev>
In-Reply-To: <213962@nixpkgs.nixlore.dev>
References: <213962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213962#issuecomment-1416795840
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It _seems_ like they did it to add this commit: [pgmodeler/pgmodeler@28c9469](https://github.com/pgmodeler/pgmodeler/commit/28c946920319d2b3293581136b59b1e133b440d8) Instead of releasing a new `v1.0.1` version.

I compared the `nix-prefetch-git` hashes of [pgmodeler/pgmodeler@`28c9469`](https://github.com/pgmodeler/pgmodeler/commit/28c946920319d2b3293581136b59b1e133b440d8) and [pgmodeler/pgmodeler@`0f250e0`](https://github.com/pgmodeler/pgmodeler/commit/0f250e08b3aaded84871a61bbe2f3ba7f7e203ce) and concur that this is indeed the commit that changed the codebase in the way that is reflected by the hashes.

While the changes were made on the `1.0.1` *branch*, the `v1.0.0` *tag* was retagged.
Oof.
