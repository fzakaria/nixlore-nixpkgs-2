From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 22:53:10 +0000
Message-ID: <104908.c733980549@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-733980549
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, little help with that please, because if I do `git branch --set-upstream-to=origin/master; git rebase -i`, there is 2000+ commits in that interactive rebase and hundreds of merge conflicts to resolve.

Edit: I think I managed. It was `git rebase -i 327338c74a3; git pull; git push -f`. Where `327338c74a3` is the last commit before I branched of. I hope that did the trick.
