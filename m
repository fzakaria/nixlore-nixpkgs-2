From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Thu, 09 Feb 2023 18:09:37 +0000
Message-ID: <215244.c1424614604@nixpkgs.nixlore.dev>
In-Reply-To: <215244@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#issuecomment-1424614604
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @talyz! I am happy with my little fix getting merged in that way. FYI the 22.11 rebase of this has worked for me so far in some actual deployments, though I haven't tested everything yet.

I don't know what discourse intends exactly with their "beta" and stable releases but had the impression that only minor changes are supposed to get merged into nixos-22.11, so it seemed like getting it onto the stable release was the thing to do.  Do you expect the latest beta version to always go into 22.11 going forward?

Also, how did you fix the mini-portile2 problem without changing update.py?
