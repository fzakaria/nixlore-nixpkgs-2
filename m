From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy change: pushing to protected branches is now blocked
Date: Tue, 15 Aug 2023 10:59:03 +0000
Message-ID: <249117.c1678753158@nixpkgs.nixlore.dev>
In-Reply-To: <249117@nixpkgs.nixlore.dev>
References: <249117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249117#issuecomment-1678753158
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The good thing is that dismissing reviews does allow merging again, even if it's your own PR. And even better: To dismiss reviews you have to give a reason, I tested this here: infinisil/github-test#2 (review)

@infinisil for the record, I'm fine with that and I withdraw my skepticism :) 
The problem I had with the previous behavior was that there was _no_ way to override it (and from my experience almost every rule tends to have an exception ;-) ). I haven't checked it so far, but if it's possible to dismiss now while having to provide a reason for that seems good to me, thanks :+1: 

> https://discourse.nixos.org/t/policy-change-pushing-to-protected-branches-is-now-blocked/31719/1

OK with this one being pinned globally, my other issue is also resolved, this provides reasonable visibility for each committer.

IIRC we haven't had notable config changes in the repo for a while and I'm not sure if there are follow-ups planned to this, but for the future I'd like to suggest to always communicate it via a globally pinned discourse topic (and perhaps even cc all of the committers in $github_issue).
