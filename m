From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make buildNpmPackage git dep lockfile fixup fail gracefully when no lockfile exists and git deps forced
Date: Wed, 17 Apr 2024 19:46:44 +0000
Message-ID: <255203.c2062094025@nixpkgs.nixlore.dev>
In-Reply-To: <255203@nixpkgs.nixlore.dev>
References: <255203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255203#issuecomment-2062094025
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Is it worth backporting to 23.11 at this point? I guess it can't hurt if we're gonna run a cycle anyways.)

(I do know people who are currently applying this patch to their 23.11 sources and there's two months of support left. And idk of any drawbacks, since it's pretty simple and I already tested for regressions?)
