From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Wed, 25 Aug 2021 23:35:42 +0000
Message-ID: <135710.c905945006@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-905945006
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have one other concern where I'd welcome your feedback. The download page for upstream (https://fossil-scm.org/home/uv/download.html) suggests a different source URL:

Please note corrected URL:
https://fossil-scm.org/home/tarball/7aedd5675883d4412cf20917d340b6985e3ecb842e88a39f135df034b2d5f4d3/fossil-src-2.16.tar.gz

The source URL that I supplied specifies the release tag and appears to be used by some distributions (e.g. Alpine and Fedora):

https://git.alpinelinux.org/aports/tree/community/fossil/APKBUILD

https://src.fedoraproject.org/rpms/fossil/blob/rawhide/f/fossil.spec

There is this comment from the primary author in a forum post:

https://fossil-scm.org/forum/forumpost/59b6fc60221ddc5b3f36b5dde88626d989c64f2c98be8433fb166e513748173b

In any case, the two URLs currently produce the same output and the nixpkgs sha256 should insure that an upstream change is detected. I can update the URL to the longer form. Please advise.
