From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 19:29:49 +0000
Message-ID: <97008.c686710940@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686710940
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good remark, I had not thought of the bisecting case. Often these type of PR's are merged instead of rebased so they're grouped together, but that still does not help you ([at least not yet](https://stackoverflow.com/questions/5638211/how-do-you-get-git-bisect-to-ignore-merged-branches/63568395#63568395)). Personally I like `git log` here clearly stating the commits that have been reverted, but given the bisecting case I have no strong opinion on it. I don't think we have guidelines on this part aside from the "commit per logical unit".
