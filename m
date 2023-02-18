From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 18 Feb 2023 06:13:08 +0000
Message-ID: <209870.c1435496291@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1435496291
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra finished with only one failure: [openssh-aarch64](https://hydra.nixos.org/build/209382662), although some jobs did not run because they have the failure as a dependency.

The failure looks clearly unrelated to this PR.  The failed job last ran correctly [here](https://hydra.nixos.org/build/208992697), so I have rebased backwards onto 8e2a123807ad.  The force-push has no other changes.
