From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 17:38:15 +0000
Message-ID: <97008.c686645169@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686645169
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh does this break the luks scenario, or just the tests?

If the luks scenario still works, I think we should go forward with the branchoff, I would rather not delay ZHF work for any one particular scenario. We could do a staging-20.09 cycle to integrate the changes after the branchoff.

EDIT:
Also, a change from last year is that the "beta" period will be a week after ZHF starts (or more accurately, ZHF was pushed forward a week). So there will still be some time to iterate on this.
