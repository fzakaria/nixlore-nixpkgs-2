From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/network-interfaces: Assign mac to new wlan interface instead of underlying one
Date: Wed, 01 Sep 2021 14:04:45 +0000
Message-ID: <135315.c910318628@nixpkgs.nixlore.dev>
In-Reply-To: <135315@nixpkgs.nixlore.dev>
References: <135315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135315#issuecomment-910318628
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approval thing is just for running the CI scripts, but yes I have commit access.

Can you squash the commits into a single one? If you've never done this before:

1. First, clean up the history (especially get rid of the merge commits, which will otherwise mess up the next operation) with `git rebase master`
2. Squash your commits into a single one with `git rebase HEAD~5`.
    1. Your text editor will come up, replace the word `pick` with `squash` in all but the first line.
    2. Replace `pick` with `reword` in the first line.
    3. Save and quit.
3. The editor will open again, this time prompting to change the commit message. I'd give it the same title as of the pull request, but try to keep it under 50 characters, otherwise it will be cut and the overflow put into the description.
