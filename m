From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Tue, 25 May 2021 00:19:59 +0000
Message-ID: <120141.c847439712@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-847439712
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply.

> do you mean who should get rid of some configuration mechanisms?

No, I wouldn't suggest that. I also have to admit that maybe the general frustration stems from other UX polishing issues that happen to occur on the same time. I'm trying to look at the bigger picture, here.

I think we can actually have a choice of goals:

1. Discourage the use of flakes alltogether.
2. Do everything we can to prevent false expectations from developing.

I think, non-purposefully, our current state optimizes for goal 1, while _actually_, as I understand it we do want to optimize for goal 2 (also to get more potential nix flakes feedback).

The PR was probably shooting a little bit over the top and probably was not 100% fit for goal 2, but I can imagine a variant of it that is.

I think @gytis-ivaskevicius mentioned somewhere he would be interested in a proposal with a 100% fit.

---

Side Note: in such proposal we can make a relatively un-obstrusive cli warning that shows which experimental features are enabled (Gytis, wdyt?).

In the user scenario I have in mind, a warning would be a good thing since the user relatively frequently might work with different nix versions in different environments, so a friendly reminder which experimential features are enabled on any given command line might actually be helpful.
