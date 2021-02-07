From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sun, 07 Feb 2021 17:13:37 +0000
Message-ID: <109094.c774711341@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-774711341
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw I agree with @samueldr that we shouldn’t introduce new compiler toolchains until we are 100% certain they do not degrade bootstrapping and/or cross. These things are hard enough to do as-is, and incredibly worthwhile, so we shouldn’t risk them for small optional improvements. (As opposed to e.g. MacOS support, which should be at most a secondary concern to non MacOS users.)

If we could cover more of these parts in hydra jobs (and effectively making them channel blockers), we could ensure they don't break without noticing it.
