From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Kernel updates 2021-03-04
Date: Thu, 11 Mar 2021 01:42:28 +0000
Message-ID: <115101.c796360390@nixpkgs.nixlore.dev>
In-Reply-To: <115101@nixpkgs.nixlore.dev>
References: <115101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115101#issuecomment-796360390
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you forgot to backport 5.4 (but backported the hardened patches for it).

It would be helpful if you could `cherry-pick -x` these, if possible, because that makes it easier to cross-reference things.

Anyways, thanks for landing these updates. I backported the 5.4 bump in 3ab2fe883ad0a31a4452ea2d59c95d537185dfd7
