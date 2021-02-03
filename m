From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Wed, 03 Feb 2021 12:23:51 +0000
Message-ID: <110843.c772469435@nixpkgs.nixlore.dev>
In-Reply-To: <110843@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#issuecomment-772469435
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Thanks for pinging me on this.  This does look like it would be helpful for rebasing stuff on `haskell-updates`.

Although I'm not very familiar with these `/` commands using GitHub actions.  

Does the `/rebase` command actually rebase a branch in a user's repo (and not just change the base branch on GitHub)?

I  was under the impression that even people with the commit bit in a repo aren't able to rebase a branch in a user's repo (even if they checked the box `allow maintainer to push to my branch` or whatever).  So I'm somewhat surprised that this functionality is available as a `/` command.
