From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sure: disable test on python 3.11 or later
Date: Sat, 21 Jan 2023 00:49:56 +0000
Message-ID: <211537.c1399106518@nixpkgs.nixlore.dev>
In-Reply-To: <211537@nixpkgs.nixlore.dev>
References: <211537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211537#issuecomment-1399106518
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why yet, but this may have broken buildbot (further more). 
Buildbot was broken before this change because of a SqlAlchemy warning. Having fixed this warning, it would seem that Buildbot would build before this commit, and break from this commit on.
Any idea why this would be the case @NickCao ? 
--> Trying to repair here : #211854
