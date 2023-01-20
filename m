From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Fri, 20 Jan 2023 19:57:12 +0000
Message-ID: <204521.c1398864242@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1398864242
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason the nodePackages generation was done in the bump commit, and not the commit that edited the node-packages.json file? Not that it matters now, since this was merged, but just curious.

The reason is sloppiness on my side :( Same goes for the deletion of `=`in the `npmDepsHash` (will fix this on next version bump). Should've done a fix up of the first commit when `generate.sh` did finally work again for me. I rushed it and didn't give it a second thought, my bad.
