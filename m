From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Sun, 25 Oct 2020 23:43:28 +0000
Message-ID: <101207.c716232636@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716232636
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically
1. fork master as it is
2. `git cherry-pick` all the commits that should be added from staging-next to that branch, one by one. This also gives them new hashes so there shouldn't be any conflicts with the reverts
3. force push that new branch to staging-next, replacing the broken history with the new one

Assuming of course that force pushing to staging-next is an option and no further mistakes happen while doing it. Either way, best sleep on it first.
