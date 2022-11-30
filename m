From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 30 Nov 2022 20:54:44 +0000
Message-ID: <194634.c1332724194@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1332724194
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay, again.

@lblasc I do want to try to incorporate the changes that have landed in `llvmPackages_14`/`git` in the interim before this PR is merged but I agree that adding regression tests and some of the other checklist items can be done in follow up PRs.

I've got `llvmPackages_15` bumped to 15.0.6 and building, locally, on `x86_64-linux`; I'm still waiting on Darwin/`aarch64-linux` before I push (I was running into unrelated issues in dependencies on those platforms yesterday — hopefully pulling in new changes from staging will fix).

I think we've got a little bit of time before the next `staging-next` cycle starts anyways: #203426
