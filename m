From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Fri, 25 Mar 2022 15:00:36 +0000
Message-ID: <165733.c1079114989@nixpkgs.nixlore.dev>
In-Reply-To: <165733@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1079114989
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, can anybody explain to me how to reproduce exactly what expression Hydra is evaluating [here](https://hydra.nixos.org/eval/1750828?filter=mips&compare=1750620&full=#tabs-inputs)? It isn't simply

`nix-shell -p hydra-unstable --run "hydra-eval-jobs -I . pkgs/top-level/release-cross.nix`



> Weird. Nothing changed between the two evaluations.

ofborg merges the PR into master before evaluating, so probably master fixed the eval issue in the meantime.
