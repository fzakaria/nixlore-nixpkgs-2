From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Mon, 25 Sep 2023 20:46:42 +0000
Message-ID: <256974.c1734439662@nixpkgs.nixlore.dev>
In-Reply-To: <256974@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#issuecomment-1734439662
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi I disagree.
1. On a project with five executables, five of them being useful for users, zero being just for development purposes, how big are the chances that a new executable just for development will be added?
2. Even more important: having an executable more than needed doesn't really harm/disturb anyone. However, *missing* an executable, in case of `sojudb` one that is necessary to setup the software, is disruptive to the user: It is a crappy UX.

> Updating or approving the update is done in good faith by the maintainer, this includes checking the changelog and looking up diffs to prevent this from happening.

I agree that this is how the process is supposed to go, however, this has already failed for *two* new executables. Relying on it for the third one doesn't seem a wise choice.

I hope I could convince you. However, since you're probably the one who decides whether this gets merged, just write „we agree to disagree“, and I'll amend, sparing us the further discussion.
