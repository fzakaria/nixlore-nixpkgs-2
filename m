From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 23 Aug 2021 06:54:55 +0000
Message-ID: <93883.c903492953@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-903492953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @peti -- any word on this? Three people in this thread have responded to your call to volunteer to co-maintain the R packages set.

Yeah, this is great! Is there anything you guys need from me to get started maintaining the package set? What is blocking you?

> r-packages is not being regularly evaluated on Hydra, etc. 

Hydra frequently evaluates https://hydra.nixos.org/jobset/nixpkgs/r-updates. One just needs to push the to-be-evaluated code to the `r-updates` branch, e.g. via a PR.
