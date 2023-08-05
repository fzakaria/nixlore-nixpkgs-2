From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Sat, 05 Aug 2023 16:49:55 +0000
Message-ID: <242019.c1666552481@nixpkgs.nixlore.dev>
In-Reply-To: <242019@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#issuecomment-1666552481
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @MaxHearnden. I updated the comment.

Since the bug is in rustc itself I think it's better to merge this rather than throwing the baby out with the bathwater and marking rustc as broken. I subscribed to the rust issue so I'll take care of reverting this when the bug is fixed.

If nobody objects I'll merge this in a couple of days since it's blocking native risc-v builds
