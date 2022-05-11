From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Wed, 11 May 2022 08:23:01 +0000
Message-ID: <170857.c1123339789@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1123339789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Fedora finally managed to ship a release with IEEE long doubles after attempting *six times*: [this bug](https://bugzilla.redhat.com/show_bug.cgi?id=1649936) is marked CLOSED CURRENTRELEASE.

The [word on the street](https://www.talospace.com/2022/05/fedora-36-released.html#comment-form) is that this stuff simply did not work until glibc 2.35.  That would definitely explain the bruise on my head and the damage to my office wall as a result of one being banged against the other.

I will revisit this after nixpkgs' glibc upgrades to glibc 2.35 or later.
