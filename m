From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Wed, 13 Sep 2023 09:57:59 +0000
Message-ID: <254763.c1717321787@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#issuecomment-1717321787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I kinda agree, but this is the pattern we have, and let's solve one problem at a time. Also `pkgsCross` seems worse, because at least many tests apply to any `pkgs` or use some of the same parameters.

@ofborg build tests.top-level
