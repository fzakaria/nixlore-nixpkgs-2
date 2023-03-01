From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnotify: unstable-2022-02-18 -> 0.9.3
Date: Wed, 01 Mar 2023 11:47:46 +0000
Message-ID: <186911.c1449985672@nixpkgs.nixlore.dev>
In-Reply-To: <186911@nixpkgs.nixlore.dev>
References: <186911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186911#issuecomment-1449985672
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like #186698 there was no sha update, but this time the rev actually used in fetchFromGithub wasn't changed either -- 58c7d5763c3fb1c32a76560c85d20a25f59d4687 (Feb 18 2022) was much older than the v0.9.3 tag (Jan 14 2023) so this hasn't updated anything.

Found this by looking for commits by ryantm-bot with "1 insertion"; @ryantm that might be another safety check worth adding?
EDIT: hmm not a good check, some have version and hash on same line...
I'm out of time for today, but given that still happened recently I'll check for more commits with 1 insertion tomorrow. How would you think that'd be best reported?
EDIT: went as far as 2021, the other few commits with '1 insertion' were false positive (sha on same line) or have already been updated again since; so we're probably good.

I'm too lazy to fix that one like I did for geeqie, as I also do not use xnotify; @azahi please?
