From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 26 Jul 2021 15:48:50 +0000
Message-ID: <93883.c886818982@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-886818982
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have discussed my thoughts about this issue in great detail at https://www.twitch.tv/videos/878608118?t=1h5m36s.
> 
> The gist of if it is that IMHO the complexity of `generate-r-packages.R` is getting out of hand and that I feel less and less able to maintain that code. I am a moderately competent user of R, but I am by no means a developer. I have never written an R package myself. I came up with some simple and straightforward solution to generate our package set a few years ago that worked, but my impression is that this code should really be taken over by someone more knowledgeable than myself.
> 
> So, I am perfectly happy to see these changes merged, but I would prefer someone else to take over the responsibility of maintaining of the R package set in that case because I don't want to find myself in a situation where that `generate-r-packages.R` script no longer works and _I_ have to feel like I'm responsible for fixing it.
> 
> If anyone is up to the task, please let me know and I'll make the necessary changes in `.github/CODEOWNERS` to make sure that all pull requests go through you. Anyone?

Hi @peti -- any word on this?  Three people in this thread have responded to your call to volunteer to co-maintain the R packages set.  Admittedly no-one has generalized this PR yet but maybe out of a sense that merging of changes to the R infrastructure has somewhat stalled, r-packages is not being regularly evaluated on Hydra, etc.  Thanks!!

cc @cfhammill @jbedo
