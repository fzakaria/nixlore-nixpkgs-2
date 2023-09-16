From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 20:39:10 +0000
Message-ID: <253711.c1722311522@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1722311522
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, friendly tip: 
To overcome the slowness of pulling nixpkgs and working with multiple branches, i tend to use git worktrees. I do a checkout of `master` in `nixpkgs/master`, then i can simply checkout a different branches in other folders while sharing the expensive git objects between all checkouts.
