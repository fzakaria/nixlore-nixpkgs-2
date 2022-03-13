From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.19.1 -> 1.19.3
Date: Sun, 13 Mar 2022 09:35:37 +0000
Message-ID: <163670.c1066061654@nixpkgs.nixlore.dev>
In-Reply-To: <163670@nixpkgs.nixlore.dev>
References: <163670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163670#issuecomment-1066061654
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested building this? I think this will probably require #161726 (in staging) (see [denoland/deno#13767](https://github.com/denoland/deno/pull/13767)), shall we revert? 🤔

I was fiddling with something in staging previously, must have the wrong impression this is in master 😅
Deno release notes didn't mention the Rust upgrade either.

Odd that Ofborg shows a neutral check status for failed evaluation, that happened to my another pull request. I think the best to do it to revert this update and wait for the current staging next. Thanks for noticing this!
