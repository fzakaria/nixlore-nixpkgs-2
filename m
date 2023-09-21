From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] trafficserver: add patches for CVE-2022-47185 & CVE-2023-33934
Date: Thu, 21 Sep 2023 19:23:03 +0000
Message-ID: <256380.r1638552866@nixpkgs.nixlore.dev>
In-Reply-To: <256380@nixpkgs.nixlore.dev>
References: <256380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256380#pullrequestreview-1638552866
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approve.

I confirm the fetch hashes are correct.  I confirm that it builds and that the nixos test passes.

I confirm that these three patches are truly three commits from trafficserver 9.2.2's commit history.

I confirm that `9.1.4-CVE-2023-33934.supplemental.patch` is a faithful adaptation of upstream commit fbb6acb1caac752e6719b912e0de971691c1ad99.

I _think_ these commits are the right ones to patch in to address these vulnerabilities, but I didn't see upstream guidance on this.  [Upstream's security advisory](https://lists.apache.org/thread/jsl6dfdgs1mjjo1mbtyflyjr7xftswhc) recommends:
> 8.x users should upgrade to 8.1.8 or later versions
> 9.x users should upgrade to 9.2.2 or later versions

This PR seems fine to proceed to me, but I am curious why we're patching 9.1.4 a lot (there are six security patches now) rather than just letting 9.x version bumps into nixpkgs 23.05.  Is a 9.1.4 → 9.2.2 bump not [backwards-compatible](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)?

Reviewed-by: chkno <chkno@users.noreply.github.com>
