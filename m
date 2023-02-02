From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Thu, 02 Feb 2023 10:36:04 +0000
Message-ID: <213598.c1413521735@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#issuecomment-1413521735
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually rebases are quite easy. The problem you have here is, that you already have been sloppy with your commits and that you have a commit that already touches maintainers file and something else.

You now have to split that commit up into 2.

It might be the easiest to do a rebase in which you move 15c085b078cd45fb2436369b23d5cc03695d044c to the first position, edit it to not touch anything but the maintainers list, and have all the other commits thereafter, squash/fixup them into a single commit for the package related stuff.

Go through all the changes again, take a carefull look if all the suggested changes have been applied.

If necessary amend the corresponding commit.

After all changes have been applied, force push.

----

If this is too much for you, create a new PR being made more carefully following the change requests given here, and having everything in the 2 commits as explained.

Be warned though, that any change you are asked for then, still has to be squashed into one of the 2 commits anyway.

You will need to learn how to git.
