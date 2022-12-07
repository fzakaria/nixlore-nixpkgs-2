From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: "no squash merges"
Date: Wed, 07 Dec 2022 14:16:43 +0000
Message-ID: <196153.c1341032674@nixpkgs.nixlore.dev>
In-Reply-To: <196153@nixpkgs.nixlore.dev>
References: <196153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196153#issuecomment-1341032674
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is obviously not a consensus _for all types of pull requests_.

Simple bumps need only one commit anyway, so squashing the fix-ups is the simplest approach.

Complicated layered changes are easier to review with chronologically structured commits (so that I can see that a part has not changed; maybe with something like evolving changesets it would work differently), and then if there is some in-repository documentation included maybe it matters less what the commit message says.

And if we really cared about detailed history, maybe we'd use a VCS that is capable of preserving distinction of what was done in staging and what in the mainline as first-class information.
