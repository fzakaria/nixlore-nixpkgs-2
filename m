From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Feb 2023 07:46:11 +0000
Message-ID: <209870.c1432655273@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1432655273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No `stdenv` on aarch64 right now: https://hydra.nixos.org/build/208989587

Passing now: https://hydra.nixos.org/build/209382685

Right now `staging-small` has ~50 failures: https://hydra.nixos.org/eval/1790710 and it looks like this PR is heading toward the same set of failures (39 successful, 20 failures, 43 jobs still queued)

The most recent `staging-small` where everything passed was ~2 weeks ago: https://hydra.nixos.org/eval/1789797 should I rebase backwards onto that or wait for `staging` to go green again and rebase onto it when that happens?

Also is there any way for me to run an entire "jobset" without setting up a complete Hydra installation?  I have plenty of `nix-daemon` builders.
