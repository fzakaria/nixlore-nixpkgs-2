From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Fri, 15 Apr 2022 15:18:50 +0000
Message-ID: <168480.c1100171065@nixpkgs.nixlore.dev>
In-Reply-To: <168480@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#issuecomment-1100171065
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks ipfs-migrator-all-fs-repo-migrations. See #161547, where I tested this and documented it in the PR description and commit message. Feel free to test this again as described in the commit message. Also see https://github.com/ipfs/fs-repo-migrations/issues/156, which I just created.

Please also run the IPFS NixOS test. Go 1.17 support seems to still be in progress: https://github.com/ipfs/go-ipfs/pull/8815.
