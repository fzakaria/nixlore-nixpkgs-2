From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Thu, 29 Apr 2021 19:39:37 +0000
Message-ID: <119640.c829534483@nixpkgs.nixlore.dev>
In-Reply-To: <119640@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#issuecomment-829534483
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk What are the next steps for this?

Sorry, I was completely sidetracked by teaching. I think the best solution would be to merge this PR to solve the issue for this derivation and create an issue that points the thread here to document the underlying problem. Someone should do a treewide check of `cargoSha256/cargoHash` to see if other derivations are affected. I currently only have access to my laptop, so I cannot easily do a tree-wide check/update.
