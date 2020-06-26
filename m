From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 16:17:41 +0000
Message-ID: <91464.c650266423@nixpkgs.nixlore.dev>
In-Reply-To: <91464@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#issuecomment-650266423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question, what happens to the other files that are modified?

What I think happened, is that original `git reset HEAD~11` was based off the commits that were done on your fork. However, your local git repo had less than 11 commits. So you also got come changes that weren't really yours mixed in.

`git rebase -i` would probably have been better, but harder to communicate how to use it over text
