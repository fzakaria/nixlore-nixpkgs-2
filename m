From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 14 Dec 2022 20:08:02 +0000
Message-ID: <201859.c1352091906@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1352091906
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FTR, `cvs2svn` is not developed anymore and it's incompatible with python3, so I'm going to ignore it and it can die when we remove python2 completely.

Given that I use it, or more precisely `cvs2git`, to convert and save some old Sourceforge projects, it would be useful to write a `throw` onto aliases.nix and redirect to another alternative tool.

(Unfortunately, the best ones are Python 2 based...)
