From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Sun, 26 Mar 2023 13:30:47 +0000
Message-ID: <223042.c1484097397@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#issuecomment-1484097397
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I this case a nixpkgs commit was used that doesn't pass the darwin channel blockers, as `nix` is transitively broken. Some sort of combined channel might have been helpful for avoiding the breakage in this one.

I am not sure whether I understand what you mean. If there are darwin channel blockers in the haskellPackages set, then they (and imo only they) should be included in the mergeable set.

> That does seem odd. Why is that? (or was that?)

Purely superficial aesthetical reasons. Mainly because it shows up in our summary table as 1 failed job on linux even when we actually don’t have any build failures on linux. (Edit: I realize I completely misunderstood the question. Luckily sterni wrote a good answer below.)
