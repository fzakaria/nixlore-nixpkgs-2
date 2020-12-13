From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Sun, 13 Dec 2020 23:41:37 +0000
Message-ID: <106625.c744089465@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-744089465
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If anyone ever needs them again, they can revert the respective commit.

It may be hard to know that these packages once existed in nixpkgs, though. So someone wanting to (re-)add one of the these packages to nixpkgs might end up writing an expression from scratch when they could have started from the old broken expression. (In fact just now I was poking around to see if I could fix `natron` -- if this PR had been merged already, I doubt I would have noticed that there was already an expression for it in the git history.)

Maybe it would be good to write the names of these removed packages in a text file and store it somewhere in the repo, so that it would be found with a simple grep of the repository for the name of the software.
