From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 07 Apr 2023 08:26:02 +0000
Message-ID: <209870.c1500065965@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500065965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(It would be easier to see the patterns if Hydra didn't count aborted jobs as being failures)

The important question is what are the new failures between [eval 1792588](https://hydra.nixos.org/eval/1792588) and [eval 1793153](https://hydra.nixos.org/eval/1793153).  Unfortunately in between those evals was a jobset that had 60k aborted jobs, so it's hard to tell what changed.  For example [this page](https://hydra.nixos.org/eval/1793153#tabs-now-fail) lists only three new failures :frowning_face: :frowning_face: :frowning_face:
