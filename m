From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Mon, 21 Aug 2023 08:39:08 +0000
Message-ID: <245704.c1685900480@nixpkgs.nixlore.dev>
In-Reply-To: <245704@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#issuecomment-1685900480
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review now, no actual rebuild are need by this pr

For packages that can be compiled with wloots 0.16 but use 0.15 will keep use 0.15

use some separate pr to handle in the future
For example https://github.com/NixOS/nixpkgs/pull/249928


 [nixos.tests.tinywl](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.tinywl.x86_64-linux) failed again recently, but  that is unrelated to this PR
