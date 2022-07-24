From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 06:33:32 +0000
Message-ID: <182654.c1193257420@nixpkgs.nixlore.dev>
In-Reply-To: <182654@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#issuecomment-1193257420
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok let me know if this is all correct. Looks like the participating counter is back to normal.

> How are you rebasing (what command are you running)? Are you pointing it at a remote that points upstream?

When I started making suggested changes, I made a branch `tere3`. I made my changes, I did git rebase -i to squash them together, then I went to `tere2` and did `git reset --hard tere3` to make `tere2` identical. But I'm not sure I did anything like that last time it happened. Maybe it's because I didn't `git pull` before pushing?
