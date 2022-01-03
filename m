From: "sneedcat" <sneedcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problem building alacritty
Date: Mon, 03 Jan 2022 19:08:58 +0000
Message-ID: <153304.c1004296476@nixpkgs.nixlore.dev>
In-Reply-To: <153304@nixpkgs.nixlore.dev>
References: <153304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153304#issuecomment-1004296476
X-GitHub-Login: sneedcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect finished. Looks like this is a compiler regression:
>
> ```
> f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b is the first bad commit
> commit f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b
> Author: Alyssa Ross <hi@alyssa.is>
> Date:   Thu Dec 2 20:35:42 2021 +0000
> 
>     rustc: 1.56.1 -> 1.57.0
> ```
>
> @alyssais Any ideas on what may be causing the issue?

It's probably this regression https://github.com/rust-lang/rust/issues/91671 .
