From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Thu, 21 Jul 2022 01:28:28 +0000
Message-ID: <181723.c1190934266@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#issuecomment-1190934266
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do anything to the pull request as long as it's not closed.

Here's how I would rebase it. With your PR branch checked out, run `EDITOR=nano git rebase -i HEAD~5` (or use your favorite editor). Follow the directions to change the last three `pick` commands to `squash`. Save the file, then edit the commit message when prompted (in this case it should be just `dwarfs: init at 0.6.1`. Finally, `git push --force` to update the pull request. It's a fairly simple process and good to know how to do.
