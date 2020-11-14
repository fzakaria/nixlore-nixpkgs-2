From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-testmon: skip broken tests
Date: Sat, 14 Nov 2020 21:42:56 +0000
Message-ID: <103786.c727269287@nixpkgs.nixlore.dev>
In-Reply-To: <103786@nixpkgs.nixlore.dev>
References: <103786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103786#issuecomment-727269287
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaict the package itself is not broken, just the wrong version of the tests (assuming a commit after v1.0.3) were included.

I'm also fine with downgrading back to 1.0.2, but tbqh that sounds more risky to me, not less.

On 14 November 2020 10:44:17 CET, Daniel Vianna <notifications@github.com> wrote:
>Wouldn't it be better to wait for this issue to be sorted upstream before we included this (broken?) version in the nixpkgs?
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/103786#issuecomment-727175704
