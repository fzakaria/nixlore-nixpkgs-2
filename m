From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python3.pkgs.twisted: 21.7.0 -> 22.2.0
Date: Tue, 10 May 2022 11:53:20 +0000
Message-ID: <165706.c1122289739@nixpkgs.nixlore.dev>
In-Reply-To: <165706@nixpkgs.nixlore.dev>
References: <165706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165706#issuecomment-1122289739
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/twisted/twisted/blob/trunk/NEWS.rst, I don't see any changes that look like very scary breaking changes --- the biggest deal seems to be https://github.com/twisted/twisted/blob/trunk/NEWS.rst#deprecations-and-removals-1 which also fixes a security issue.

Additionally, Twisted seems to follow a date-based versioning scheme, so "major version" isn't really significant here. I'll open a backport PR :)
