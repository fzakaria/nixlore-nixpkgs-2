From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager can't use zpool for storage(cant refresh volume list)
Date: Sun, 07 Aug 2022 10:26:45 +0000
Message-ID: <169387.c1207376782@nixpkgs.nixlore.dev>
In-Reply-To: <169387@nixpkgs.nixlore.dev>
References: <169387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169387#issuecomment-1207376782
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shawn8901 I just ran into the same issue.
As far as I can tell, the fix from #178485 should be included in the current 22.05 I am using.

I believe the problem stems from another issue (which I, as of now, do not fully understand; Still trying to find out what differs from my older setups):
On the affected system, I do not have a `/dev/zvol` folder (which is referenced in the pool location).

Should we reopen this or better create a new issue?
