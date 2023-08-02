From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Wed, 02 Aug 2023 05:15:43 +0000
Message-ID: <213122.c1661508301@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1661508301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce this issue pretty reliably, if you could point me towards some docs on how to run the `hibernate` test you linked above I'm happy to have a try.

Clone this repository and you can run the existing hibernate test with the following command: `nix-build . -A nixosTests.hibernate` (run from root of project directory).

You can edit that hibernate file (`nixos/tests/hibernate.nix`) and see if you can replicate the issue your facing. You can also reference the example I had for Btrfs above.

**Note:** I can at least confirm that resume from hibernation is working on Btrfs
