From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: TL;DR
Date: Wed, 14 Oct 2020 04:17:56 +0000
Message-ID: <100462.c708146150@nixpkgs.nixlore.dev>
In-Reply-To: <100462@nixpkgs.nixlore.dev>
References: <100462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100462#issuecomment-708146150
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First, this weakens the condition on closure; with this new text, it suggests that any of the pinged people can determine that they themselves don't have a vested interest promoting the resolution, and thus close it. This is bad, because if the issue is, "XYZ is isn't working", then the issue should not be closed when somebody loses interest in making it work, but only when XYZ is working again, or if software XYZ became obsolete.

Good catch, wasn't intended!

> Second, it encourages a new mode of "well just close the issue for now even though it's still an issue, and suggests others can reopen it if they feel like it". This is a strong change from what the bot suggested so far.

Indeed, but better be honest. Opening an issue or PR comes with great responsibility. Else, the real spammer is the proponent. So if the proponent doesn't have the capacity, motivation or intention to move things forward, they should step down. But since only authors at first are reckoned to have this implicit "ownership" / responsibility, and nobody has already stepped up and said "I'm taking this over", then they authors should be fair and clearly give way for others by closing (and freeing their locked ownership). 

This is not true for any long standing issues submitted by the veterans of the project, but the stalebot probably is not for the veterans anyway. AFAIK, there veterans could tell the stalebot to shut up perpetuously by adding a new label which the stalebot disregards. I'm adding this into this PR, to completely address this concern.
