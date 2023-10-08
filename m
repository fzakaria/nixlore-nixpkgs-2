From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Sun, 08 Oct 2023 05:21:37 +0000
Message-ID: <259147.c1751924459@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1751924459
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @johnrichardrinehart personally I would prefer option 2, although I don't know how feasible it is (especially the fetchTree part went above my head)
> 
> If not option 2, then I would prefer option 3.

Nice. Ranked-choice voting. 2 -> 3 -> 1 for @SayantanRC .

Given the fragility/centralization of 2 my vote is

3 -> 1 -> 2

I just learned that `postman` deleted all user data on upgrade unless you created an account. That's kind of icky and I'd rather not lower the bar (by having this repo in `nixpkgs`) and encourage adoption. But, if users really want it then I don't like the idea of OSS being responsible for the time spent managing infrastructure for `postman` (who otherwise would and used to provide it) and bearing responsibility for the security issues that arise from that. So, that's how I'm rationalizing my vote.

I'm working on packaging `bruno` now.
