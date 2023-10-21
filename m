From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sat, 21 Oct 2023 18:15:24 +0000
Message-ID: <258614.c1773883210@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1773883210
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rrbutani I'm not sure how I could safely unsquash the commits.

Anything is safe as long as you have a backup!

Do a rebase to modify the commit, then `git reset --hard HEAD~` to undo the commit, then copy the files, commit that, then `git checkout ORIG_HEAD` to the files back into the state they were in before the reset.
