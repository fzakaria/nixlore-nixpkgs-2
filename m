From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Tue, 02 May 2023 22:42:04 +0000
Message-ID: <228986.c1532245166@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#issuecomment-1532245166
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I can try to split the cosmetic changes. The only problem is the redundant waiting for ofborg CI.

I'm mostly indifferent to splitting out the cosmetic changes at this point. It would have made it a much easier review if they were split out from the start, and it would probably be better to do that in future PRs, so that it is easier to pull apart what's a functional change and what's not. But I've also already reviewed this as-is and confirmed things work and it's not *that* horrible of a diff

Since they brought it up, I'll leave it to @jtojnar if they would rather it be split out or are fine to let this get merged (if needed, I can even just split it out myself if you don't want to/don't have the time to and push to the PR myself)
