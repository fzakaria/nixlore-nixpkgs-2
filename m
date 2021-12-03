From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] libxc: fix darwin build
Date: Fri, 03 Dec 2021 05:47:20 +0000
Message-ID: <148229.r822273982@nixpkgs.nixlore.dev>
In-Reply-To: <148229@nixpkgs.nixlore.dev>
References: <148229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148229#pullrequestreview-822273982
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me:

Result of `nixpkgs-review pr 148229` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.pyscf
- python39Packages.pyscf

  1 package built:

- libxc

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
