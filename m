From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate: Fix sshfs exclusion
Date: Tue, 24 Nov 2020 02:09:45 +0000
Message-ID: <104727.c732540303@nixpkgs.nixlore.dev>
In-Reply-To: <104727@nixpkgs.nixlore.dev>
References: <104727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104727#issuecomment-732540303
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I felt bad not checking the "Tested via one or more NixOS test(s)" box, so I [made](https://github.com/NixOS/nixpkgs/compare/master...chkno:fuse-dot-sshfs-with-test) a [locate test](https://github.com/NixOS/nixpkgs/commit/4dff81b137afe2af46146db9094a1fb52980201f) and [verified this sshfs change](https://github.com/NixOS/nixpkgs/commit/3dd6ba3f9c1c17d68d457a38cc772d8943bc5734).

@SuperSandro2000 , who already reviewed this: Would you prefer that I bring the test into this PR, or create a separate PR for it?
