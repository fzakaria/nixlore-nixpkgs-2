From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Tue, 11 Jul 2023 04:16:10 +0000
Message-ID: <242528.c1630084777@nixpkgs.nixlore.dev>
In-Reply-To: <242528@nixpkgs.nixlore.dev>
References: <242528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242528#issuecomment-1630084777
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JulienMalka Thanks for the quick response.
> 
> > Upstream is irresponsive and there is no PR open. I also had to adapt it a little bit for it to apply cleanly. So I don't think we can do anything else that carry it in nixpkgs, tell me if you have another idea.
> 
> How about sending a PR to the upstream repo, and then just fetching that PR/commit with `fetchpatch`? That would at least help other Haskellers (non-nix users) who encounter this same problem, and be a little better than carrying around the patch here in nixpkgs.

I can definitely try that :)
