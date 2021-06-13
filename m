From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sun, 13 Jun 2021 10:07:57 +0000
Message-ID: <126663.c860185658@nixpkgs.nixlore.dev>
In-Reply-To: <126663@nixpkgs.nixlore.dev>
References: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663#issuecomment-860185658
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fatal: unable to detect ssh version

@bryanasdev000 I saw the same error on [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.amdvlk.x86_64-linux) when searching for amdvlk yesterday, but I can’t reproduce it locally, neither with nix, nor with nixUnstable.
Seems like a repo update may have broken it for a while? https://github.com/NixOS/nixpkgs/pull/125317#issuecomment-852690890
I’ll create an update to 2021.Q2.5 tomorrow, maybe that fixes hydra.

> I'm not really sure if this is an issue in of itself, but people might pop up in the future with these problems too?

Nice to hear that you got it working.
I hope amdvlk gets build on hydra, so people don’t need to build it themselves (at least I don’t want to build it on a laptop and wait hours for it to finish!). So, I hope this is not a big problem.
