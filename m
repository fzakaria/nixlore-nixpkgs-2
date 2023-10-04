From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Wed, 04 Oct 2023 07:03:55 +0000
Message-ID: <258857.c1746260159@nixpkgs.nixlore.dev>
In-Reply-To: <258857@nixpkgs.nixlore.dev>
References: <258857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258857#issuecomment-1746260159
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then what gets backported to 23.05? Are we going to backport the upgrade? Seems like a pretty major change for the stable branch.

Both 2.37 (what we have on 23.05) & 2.38 (what we have on staging) have the fix in their release branches, so we can update the patchlevel again.
