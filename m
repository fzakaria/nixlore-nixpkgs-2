From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.5 -> 1.19.6
Date: Fri, 17 Feb 2023 13:17:46 +0000
Message-ID: <216379.c1434639926@nixpkgs.nixlore.dev>
In-Reply-To: <216379@nixpkgs.nixlore.dev>
References: <216379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216379#issuecomment-1434639926
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we want minimum notice periods, unless they're very short (much less than a day).  We decided to start these staging cycles in response to the git security issues, to get them out as quickly as possible.  Artificially delaying the cycles would mean delaying security updates.

Stuff should only **need** to to go into a particular staging cycle if it's a security fix or a fix for a regression.  We have a process for keeping track of security updates and making sure they get into the cycle if appropriate — it's the security triage matrix room.  It's kept very low traffic on purpose (we have a separate room for discussion), and the process from what I've seen has worked very well for security fixes that have been posted there.  We were not aware of these Go updates, because they were not posted there.  If they had been, we would have known to hold off on starting the cycle until they were merged.
