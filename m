From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Thu, 31 Mar 2022 17:48:14 +0000
Message-ID: <166451.c1084920759@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1084920759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I rebase the commit onto staging-next or do you prefer a cherry-pick? I'd suggest the cherry-pick ashttps://github.com/[/pull/165642](https://github.com/NixOS/nixpkgs/pull/165642) has already been merged to staging.

Picked that commit into staging-next, please rebase onto staging-next. <s>That's easiest to create the backport.</s>

Backporting will be done by hand as the mentioned PR has already been backported into staging-21.11.
