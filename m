From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lxd: add preseed option
Date: Mon, 04 Sep 2023 18:28:16 +0000
Message-ID: <253283.c1705603841@nixpkgs.nixlore.dev>
In-Reply-To: <253283@nixpkgs.nixlore.dev>
References: <253283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253283#issuecomment-1705603841
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixosTests.lxd on aarch64-linux — Unexpected error: command failed with exit code 1

This is the VM test failing from my previous work. I think we’ll need to disable this test on aarch64 for now. ~Any tips on best way to disable just the VM test only on aarch64?~

edit: I see the prior art in nixos/tests
