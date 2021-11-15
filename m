From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Mon, 15 Nov 2021 15:25:34 +0000
Message-ID: <145697.c969021456@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#issuecomment-969021456
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having looked at a few of these out of tree wireless drivers, the are quite a few repo's that seem to support the same things, so it's hard to get one source of truth. Many have patches to get them into the more 'exotic modes' of operation, like this driver for example.

Although we have fairly good integration testing via Nixos tests , we need a test farm of real machines, connected  to real hardware, to do bare metal nixos testing in realtime!...  :-). I hear of projects in the embedded space, that do exactly that.

You can but dream(2nix) of something like this one day.

again, this is a just a build error (ipx.h removed from 5.15), which is a clear show stopper, but to verify it actually works... you need hardware, and someone that cares about nixos+5.15+rtl cards!
