From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] trafficserver: add patches for CVE-2022-47185 & CVE-2023-33934
Date: Thu, 21 Sep 2023 19:57:55 +0000
Message-ID: <256380.c1730211640@nixpkgs.nixlore.dev>
In-Reply-To: <256380@nixpkgs.nixlore.dev>
References: <256380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256380#issuecomment-1730211640
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"backwards compatible" is quite a fuzzy concept. All releases - major, minor or even patchlevel version bumps have the possibility to introduce new bugs and subtle behaviour changes. We don't have any way of knowing what subtle behaviours users of the stable branch are relying on - people use the stable branch because they don't like unexpected surprises. If we can, without a huge amount of effort, fix specific serious issues with a package while avoiding making other changes, we generally will.

In this case, if upstream thought the changes from 9.1.x to 9.2.x warranted a minor version bump, that's enough to suggest to me we should make _some_ effort to avoid it.
