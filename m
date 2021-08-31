From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaformatter: fix darwin build
Date: Tue, 31 Aug 2021 18:11:03 +0000
Message-ID: <136297.c909479278@nixpkgs.nixlore.dev>
In-Reply-To: <136297@nixpkgs.nixlore.dev>
References: <136297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136297#issuecomment-909479278
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what is causing this issue.
on #123530 it [builds on darwin](https://github.com/NixOS/nixpkgs/pull/123530/checks?check_run_id=2621381006)
on #134669 it [fails on darwin](https://github.com/NixOS/nixpkgs/pull/134669/checks?check_run_id=3363465863)
There is no changes to luaformatter between these commits, might be changes to `stdenv` that is causing the issue
