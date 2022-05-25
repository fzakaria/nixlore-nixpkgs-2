From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] logrotate: fix CVE-2022-1348
Date: Wed, 25 May 2022 20:37:12 +0000
Message-ID: <174584.c1137824473@nixpkgs.nixlore.dev>
In-Reply-To: <174584@nixpkgs.nixlore.dev>
References: <174584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174584#issuecomment-1137824473
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 requested changes on this pull request.
> 
> I'd rather have
> https://github.com/logrotate/logrotate/commit/1f76a381e2caa0603ae3dbc51ed0f1aa0d6658b9
> and
> https://github.com/logrotate/logrotate/commit/addbd293242b0b78aa54f054e6c1d249451f137d
> `fetchpatch`d, tbh.
> https://github.com/logrotate/logrotate/releases/tag/3.19.0 seems like
> it has some backwards-incompatible changes.

I tried this before and reported the failure in the original PR [0]. The
two commits cannot be directly patched on top of 3.18.1. I will look
into this tomorrow and create a patch for the 3.18.1 branch.

[0] https://github.com/NixOS/nixpkgs/pull/174565#issuecomment-1137706415
