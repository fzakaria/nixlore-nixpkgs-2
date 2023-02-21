From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 21 Feb 2023 14:56:23 +0000
Message-ID: <216202.c1438626061@nixpkgs.nixlore.dev>
In-Reply-To: <216202@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#issuecomment-1438626061
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of this. Can you open a backport with the three commits that aren't cb8d827b9a4c1863c37c0b124f78da93b3b5cb05?

AFAIK we don't really have any good policies around this stuff, so let's just go with best effort to ship secure software while not breaking the stable release, which in this case is backporting the fixes, but not the `knownVulnerabilities`.
