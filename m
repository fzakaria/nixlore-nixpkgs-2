From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] rspamd: 2.5 -> 2.6
Date: Sun, 08 Nov 2020 15:00:40 +0000
Message-ID: <103139.r525816061@nixpkgs.nixlore.dev>
In-Reply-To: <103139@nixpkgs.nixlore.dev>
References: <103139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103139#pullrequestreview-525816061
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upgrades past point releases aren't great on stable releases, but given the fact that segfaults at start make rspamd not very reliable (it'll eventually work because of systemd restarts, but may give up if you're unlucky and it happens too many times in a row, and given that rspamd upstream doesn't really make it clear which commit in 2.6 fixes this specific problem, and given that I also use 2.6 for a while now on NixOS 20.09 to make it practical as a mailserver, I think we should do this backport.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
