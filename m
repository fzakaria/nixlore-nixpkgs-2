From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.13 -> 8.14
Date: Sun, 27 Aug 2023 22:18:22 +0000
Message-ID: <251357.c1694775140@nixpkgs.nixlore.dev>
In-Reply-To: <251357@nixpkgs.nixlore.dev>
References: <251357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251357#issuecomment-1694775140
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All other things being equal, I like the idea of having the intended-as-latest version of Wine be indeed the latest we have…

Waiting a bit if that waiting helps to fix something is fine, but it sounds like no new breakage and also your patch will be in put it in place in preparation for later-stage fixes.

Should I first: a) add you as a maintainer, b) mark something as broken on some subset of platforms?

(When the problem is a segfault, I don't even know if it translates between two CPU arches for Darwin…)
