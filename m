From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] logrotate: fix CVE-2022-1348
Date: Wed, 25 May 2022 20:09:42 +0000
Message-ID: <174584.r985412837@nixpkgs.nixlore.dev>
In-Reply-To: <174584@nixpkgs.nixlore.dev>
References: <174584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174584#pullrequestreview-985412837
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd rather have https://github.com/logrotate/logrotate/commit/1f76a381e2caa0603ae3dbc51ed0f1aa0d6658b9 and https://github.com/logrotate/logrotate/commit/addbd293242b0b78aa54f054e6c1d249451f137d `fetchpatch`d, tbh. https://github.com/logrotate/logrotate/releases/tag/3.19.0 seems like it has some backwards-incompatible changes.
