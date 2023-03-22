From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Wed, 22 Mar 2023 02:47:31 +0000
Message-ID: <220751.c1478846839@nixpkgs.nixlore.dev>
In-Reply-To: <220751@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#issuecomment-1478846839
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason after fetching these patches this still doesn't build for me as the [test_xaccFreeAccount](https://github.com/Gnucash/gnucash/blob/7a4a959a9e316fe03431c9ea2333cf437ce74baa/libgnucash/engine/test/utest-Account.cpp#L859) test fails

Actually there is a fix for this, ~~I will test this in 12 hours~~

- https://github.com/Gnucash/gnucash/commit/1020bde89c77f70cee6cc8181ead96e8fade47aa

This builds for me after picking this
