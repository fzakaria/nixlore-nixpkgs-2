From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: unlink withNuma from withEmbedded
Date: Wed, 15 Feb 2023 14:12:01 +0000
Message-ID: <215334.c1431433391@nixpkgs.nixlore.dev>
In-Reply-To: <215334@nixpkgs.nixlore.dev>
References: <215334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215334#issuecomment-1431433391
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> forgot about this, 

No worry. Btw, thanks for reviewing!

> sorry. can't this go to master?

Last time I checked, it would create a merge conflict in staging, unless maria PR (#214981) is already at master. (which seems to not be yet). See tracker: https://nixpk.gs/pr-tracker.html?pr=214981

Cherry-picking `616d1877e39d516d32a3379c197d67d712388072` to staging causes no conflict.
Cherry-picking to master causes conflict that would have to be manually solved (in staging) by whoever is doing the syncing between staging/staging-next/master.

IMO this should be merged to `staging` to avoid a conflict and lessen work for whoever is doing syncing between staging/master branches in nixpkgs.
