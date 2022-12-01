From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.unittest2: mark as disabled for python310 and onwards
Date: Thu, 01 Dec 2022 19:32:57 +0000
Message-ID: <154264.c1334261203@nixpkgs.nixlore.dev>
In-Reply-To: <154264@nixpkgs.nixlore.dev>
References: <154264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154264#issuecomment-1334261203
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/pull/203986 to replace this PR and https://github.com/NixOS/nixpkgs/pull/154650. It's a draft right now because it depends on just a couple of unmerged PRs at the moment.

It takes the intermediate step of moving `unittest2` to `python2-modules`. I'm going to see if those last dependencies on `unittest2` in `python2-modules` can be removed too afterward, but I like taking this step first for clarity and because it solves most of the future maintenance pain.

Thank you and Jon for kicking off this effort initially.
