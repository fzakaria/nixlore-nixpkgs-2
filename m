From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] kdeApplications: expose missing packages, fix hydra
Date: Wed, 30 Sep 2020 03:31:01 +0000
Message-ID: <99139.c701136009@nixpkgs.nixlore.dev>
In-Reply-To: <99139@nixpkgs.nixlore.dev>
References: <99139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99139#issuecomment-701136009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing `nix-shell -p hydra-unstable --run 'hydra-eval-jobs -I . nixos/release.nix'` seems to be doing a normal hydra eval now, instead of immediately failing
