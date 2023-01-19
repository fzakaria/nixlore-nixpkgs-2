From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbkb: init at 1.1
Date: Thu, 19 Jan 2023 19:30:19 +0000
Message-ID: <211487.c1397496787@nixpkgs.nixlore.dev>
In-Reply-To: <211487@nixpkgs.nixlore.dev>
References: <211487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211487#issuecomment-1397496787
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, does anybody know why my git rebases pull random unrelated commits in? I must be doing something different from what you guys are.

1. Accepted Anderson's suggestions on the GH web interface
2. Pulled the GitHub branch to my local one
3. Ran `git rebase -i HEAD~5` to get the interactive rebase page
4. Left the original commit at "pick", set the second to "squash" so a note would be added, set the other 3 to "fixup"
5. The result correctly merged all those commits.
6. Push to GH and discover that the PR randomly tagged @figsoda's commit despite it being totally unrelated.

This was happening last time I submitted a PR as well.
