From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.interval: 4.1.0 -> 4.1.1
Date: Sat, 08 May 2021 18:46:26 +0000
Message-ID: <122214.c835468114@nixpkgs.nixlore.dev>
In-Reply-To: <122214@nixpkgs.nixlore.dev>
References: <122214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122214#issuecomment-835468114
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildPhase` and `installPhase` warnings are my mistake... `mkCoqDerivation` should be fixed at some point (but this is independent from this PR). As for the dependency on `mathcomp` in looks spurious indeed (and might be my mistake too, but we can fix it here).
Other than that I'm fine with the PR.
