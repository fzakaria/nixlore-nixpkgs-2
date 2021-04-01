From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Thu, 01 Apr 2021 14:25:49 +0000
Message-ID: <118109.c811945104@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-811945104
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, would you also discourage the usage of tools such as [nixpkgs-update](https://github.com/ryantm/nixpkgs-update)? It seems like managing a software repository as huge as nixpkgs without any sort of automation is a pretty serious bottleneck.

PR authors may already be using it without even mentioning.

Security concerns are always important, but they also need to be weighed against other concerns like practicality, i.e. how likely is it that someone would attempt to exploit this, vs how useful it is to have the ability to find plugins in an automated fashion.

Given the "cost vs benefit" of an attack like you mention, I don't feel it's a very likely attack vector. In other words, the cost outweighs the risk in my book.

Also, I think it is reasonable to expect a PR reviewer to actually checkout the given branch and run a quick test of the plugins being added, not to mention the author. As a mitigation, we could explicitly request in the scripts help message (and possibly in the docs) to mention in the PR description if the search functionality has been used.

I intend to do this for each of these plugins, and will indicate when I have completed that check in the OP. I have some extra time to do so later today.
