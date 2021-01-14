From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Thu, 14 Jan 2021 15:59:22 +0000
Message-ID: <109235.c760289385@nixpkgs.nixlore.dev>
In-Reply-To: <109235@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#issuecomment-760289385
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IDK why this is happening but when I force push my squashed commits it pushes the commit before it too.

if you're doing `git rebase -i`, you're probably specifying a range which includes the commit before yours. You can do `git branch --set-upstream-to=origin/master` to enable just doing `git rebase -i` and git will be able to determine your specific commits

 `git rebase -i` is a powerful command which achieves this, I created a small video demonstrating it's use [here](https://www.youtube.com/watch?v=OR8Q-4PLalc). A more indepth text tutorial can be found [here](https://www.atlassian.com/git/tutorials/rewriting-history/git-rebase)
