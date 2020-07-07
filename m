From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: Test failure
Date: Tue, 07 Jul 2020 11:03:10 +0000
Message-ID: <92518.c654776191@nixpkgs.nixlore.dev>
In-Reply-To: <92518@nixpkgs.nixlore.dev>
References: <92518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92518#issuecomment-654776191
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the sage test suite has been broken due to some hard-to-track-down issue in the last python packages update. The sagenb issues is new to me though. I just didn't have enough time to track this down yet. Help is appreciated.

> It may also be worthwhile to put some effort into packaging Sage 9.1 and 9.2. But these use python3 as a base so the update may be non-trivial.

I have already put a lot of effort into that. The issue is that upstream did the python3 switch in a way that made it very hard for distro maintainers. Again, I already put a lot of hours into it but didn't have the time to finish it. I was also a bit demotivated since the difficulties were unnecessary in my opinion. Hopefully the next release will make it easier. See https://github.com/NixOS/nixpkgs/pull/70474 for details. Again, help appreciated.
