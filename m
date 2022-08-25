From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Build emacs packages on Hydra
Date: Thu, 25 Aug 2022 15:46:46 +0000
Message-ID: <188110.c1227453109@nixpkgs.nixlore.dev>
In-Reply-To: <188110@nixpkgs.nixlore.dev>
References: <188110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1227453109
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should make it clear that I didn't mean to imply that this PR is "wrong" (or correct even). Just that it's most likely a noticeable count of jobs for the farm, future mass rebuilds, etc.

Right, that's something I was well aware of already, and historically has been the reason why we didn't eval them, but as I stated in the PR body, I think the reasoning has shifted with the much increased build times.

And sorry for my somewhat grumpy tone, I should stop responding to Github for today...
