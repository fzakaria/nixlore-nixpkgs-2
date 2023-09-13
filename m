From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Wed, 13 Sep 2023 11:17:39 +0000
Message-ID: <254920.c1717432545@nixpkgs.nixlore.dev>
In-Reply-To: <254920@nixpkgs.nixlore.dev>
References: <254920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254920#issuecomment-1717432545
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`lib.systems.equals`](https://github.com/NixOS/nixpkgs/pull/237512) (alongside https://github.com/NixOS/nixpkgs/pull/239132) that this PR uses wasn’t backported to 23.05 😅
I’d be nice to have though since it is not a breaking change.
