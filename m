From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Tue, 23 Mar 2021 21:56:50 +0000
Message-ID: <117405.c805293131@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805293131
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > thus switch to the more compact fetchFromGithub helper
> 
> This doesn't seem to contain e.g. `node_modules`. Have you checked whether the UI is working fine with this change? (The test doesn't cover that IIRC).

Oh yeah, now that you mention it I remember such a thing.
No, I haven't checked that. I'm currently deploying my PR to my gitea instance, so let's wait and see.

Regarding nixpkgs-fmt it is up to you whether I split that into a separate commit or completely leave it out. But after done once, it might help keeping the diffs easier to review – until the next formatter comes up ;)
