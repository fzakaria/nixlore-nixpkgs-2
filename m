From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Fri, 22 Jul 2022 03:33:10 +0000
Message-ID: <182405.c1192143961@nixpkgs.nixlore.dev>
In-Reply-To: <182405@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#issuecomment-1192143961
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I did the hard reset correctly, somehow it closed while I did so

Did you push after you did the reset, but before you added the commits?

> the changes are on the 3 commits that should've been from the start

This should be 2 commits: one adding yourself as a maintainer (`maintainers: add CaptainJawZ`) and one adding the package (`furtherance: init at 1.5.1`). If you'd like to learn how to do an [interactive rebase](https://www.atlassian.com/git/tutorials/rewriting-history/git-rebase) to achieve this commit history, feel free, it's a great tool. Otherwise, you can reset + make the commits in that order, and you'll be fine all the same.
