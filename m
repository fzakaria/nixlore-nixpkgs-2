From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernel updates 2022-09-29
Date: Thu, 29 Sep 2022 20:47:41 +0000
Message-ID: <193561.c1262798725@nixpkgs.nixlore.dev>
In-Reply-To: <193561@nixpkgs.nixlore.dev>
References: <193561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193561#issuecomment-1262798725
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernels are building and working fine for me. For testing purposes I reverted the PR I linked above to make `kernel-generic.nix` evaluatable again.

The thing is, I'm kinda hesitant to push the revert because the change is related to fixing a channel blocker (cc @roberth).

I'll remove the draft status though because the kernel updates seem fine.
