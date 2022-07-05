From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Tue, 05 Jul 2022 23:14:01 +0000
Message-ID: <180018.c1175591301@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#issuecomment-1175591301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs, we good to go? :)

I think so.  My build has not finished, but I don't want to hold things up here.  All of my mipsen are busy doing builds based on #180223 right now.  That PR will commit a bootstrap-files hash for mips64el which does *not* include this PR.  So if this PR causes problems (very unlikely) dealing with it won't require a new bootstrap-files.

I think this PR should merge.
