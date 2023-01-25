From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 25 Jan 2023 18:21:20 +0000
Message-ID: <194634.c1404041176@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1404041176
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say get the last 1-2 things done if they _really_ can't be done afterwards, run tests if necessary, and then land this - dealing with fallout afterwards directly on `master`.
> 
> The upside to this is, that while contributing a fix for a specific issue to this large changeset is not very ergonomic for other users, fixing whatever they need in a PR themselves is very doable for downstream packages in nixpkgs.

Agreed. I've got all of the remaining things (bump to 15.0.7, fixing the license, "fixing" x86_64-darwin LLVM tests, applying the changes from the 5 PRs that merged since I last checked) resolved in my local checkout with the exception of #193636 which I still haven't been able to reproduce (I think I need to be on a Linux host; I'll have access to one in a couple of hours).

@wegank is it okay if I push or should I wait for the ofborg run you kicked off to finish?
