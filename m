From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] glibc: 2.31 -> 2.31-74 (CVE-2019-25013 CVE-2020-29562 CVE-2021-3326)
Date: Sat, 30 Jan 2021 15:15:14 +0000
Message-ID: <109123.r579764166@nixpkgs.nixlore.dev>
In-Reply-To: <109123@nixpkgs.nixlore.dev>
References: <109123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109123#pullrequestreview-579764166
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What I did:

- Check that 2.31-master.patch.gz was generated with the mentioned commands.
- Check that CVEs of all removed patches were actually fixed in `release/2.31/master`, due to `NEWS`.

Also I'm currently rebuilding my whole system with this PR and will merge if it succeeds.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
