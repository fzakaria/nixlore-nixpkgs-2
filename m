From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Mon, 13 Mar 2023 04:47:25 +0000
Message-ID: <220751.c1465504149@nixpkgs.nixlore.dev>
In-Reply-To: <220751@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#issuecomment-1465504149
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this PR **is** not enough as jtojnar said, you need to cherry-pick this commit to the gnome branch before building since glib 2.76 is **not** on master/staging branch and ofborg/nixpkgs-review is not useful if the merge base is master.

(Also the commit message mentions glib**c** but I think this is a fix for glib)
