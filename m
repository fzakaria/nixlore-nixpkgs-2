From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sat, 05 Dec 2020 17:02:46 +0000
Message-ID: <105846.c739321399@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739321399
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Should I change and force push or do you think it's fine to leave it as is for now?

@rb2k Yes, changing (usually with `git rebase --interactive`) and force-pushing is right.

I think your last force-push wasn't as intended though, e.g. https://github.com/NixOS/nixpkgs/pull/105846/commits currently shows 12 commits, one of them being a merge commit.
