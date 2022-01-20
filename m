From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use `uniq` in the type of system.build
Date: Thu, 20 Jan 2022 23:11:22 +0000
Message-ID: <155963.c1018007864@nixpkgs.nixlore.dev>
In-Reply-To: <155963@nixpkgs.nixlore.dev>
References: <155963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155963#issuecomment-1018007864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg evaluates fine. The error on arm is caused by a build failure after eval, caused by a full disk.

I hope not too many collisions exist out there, because they're about to be discovered -- well, except for the fraction of users that turned away because they couldn't figure out why their config or module didn't apply because of the silent collisions. Sad.

Let's fix this problem for current and future configs. Merging.
