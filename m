From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Tue, 03 Oct 2023 22:52:36 +0000
Message-ID: <258857.c1745849173@nixpkgs.nixlore.dev>
In-Reply-To: <258857@nixpkgs.nixlore.dev>
References: <258857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258857#issuecomment-1745849173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch is already on the 2.38 & 2.37 release branch, so we can just update the patchlevel.

Then what gets backported to 23.05?  Are we going to backport the upgrade?  Seems like a pretty major change for the stable branch.

I mean sure, we should update the patch tarball, but if we do that *first* there is no way to reference a single commit to backport *only* the fix.
