From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Fri, 22 Jul 2022 03:08:05 +0000
Message-ID: <182405.c1192133122@nixpkgs.nixlore.dev>
In-Reply-To: <182405@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#issuecomment-1192133122
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You managed to add e30273467ebc97415ed248b63d1284ab8bc23e4c somehow. Was this an artifact of the rebase or something?

I'm not sure if trying to salvage this branch is really worthwhile... at some point I'll suggest that you [add an upstream remote](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/configuring-a-remote-for-a-fork) and `git reset --hard upstream/master`, then add your changes, commit, and force push.

I have write permissions to your fork, if you'd like me to try and fix this without having to screw around with git yourself. Feel free to try to fix this yourself, though, your work is still here, so you won't lose anything if things don't work out.
