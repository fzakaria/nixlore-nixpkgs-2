From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: fix cross compilation
Date: Fri, 03 Feb 2023 22:54:38 +0000
Message-ID: <210149.c1416501044@nixpkgs.nixlore.dev>
In-Reply-To: <210149@nixpkgs.nixlore.dev>
References: <210149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210149#issuecomment-1416501044
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been 3 weeks. Would be nice to rebase this.

nixpkgs-review throws with error for packages hepmc3 (version 3.2.5) and root (pkgs/applications/science/misc/root). (Which don't build at staging.)

> error:       … while querying the derivation named 'hepmc3-3.2.5'

Then quits.

(I have set `-b staging` branch for nixpkgs-review, or else it would rebase to master, which would conflict.)

Note: This message is now outdated because of rebase.
