From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Wed, 22 Jul 2020 16:42:54 +0000
Message-ID: <89453.c662562069@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-662562069
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we both agree that runVend should work for these packages but it doesn't.

Nope - perfect is the enemy of the good, we should just merge even without those packages working. I've said this repeatedly + stand by it.

> If we can't get those packages to work with runVend we should find out why so we have some assurance that it isn't going stop working for the packages it does currently work with.

I think telling someone who is making an improvement that their work wasn't perfect so you're rejecting it is a pretty  rude attititude. You have a massive power differential over someone without commit powers. Not everyone has infinite time to commit to open source, let alone run down something minor that you're worried about. In this case if it broke in the future, falling back to the old format (which is in the git history) would be pretty acceptable. It also shows a pretty stark lack of empathy for packagers who have been asking for this for months :(. I personally am also feeling massively frustrated, to the point where a) I'm working on tooling to maintain a hard fork of nixos, and b) seriously considered not upstreaming improvements to nix for fear that you would review them.
