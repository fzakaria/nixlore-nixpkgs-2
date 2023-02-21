From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 21 Feb 2023 18:16:54 +0000
Message-ID: <209870.c1438910546@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1438910546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay ofborg is happy again but now Hydra is showing 35 jobs "cancelled" (which somehow counts as a failure?) and 51 jobs stuck queued for over a day.

https://hydra.nixos.org/eval/1790950

Could somebody kick Hydra?

Once it builds the current state of this PR I will rebase, which will shrink the size of the PR quite substantially (a bunch of parts of it have merged as separate PRs).
