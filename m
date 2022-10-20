From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] abseil-cpp: lock in provided vocabulary type
Date: Thu, 20 Oct 2022 08:39:49 +0000
Message-ID: <196718.c1285151830@nixpkgs.nixlore.dev>
In-Reply-To: <196718@nixpkgs.nixlore.dev>
References: <196718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196718#issuecomment-1285151830
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having them in the same link command would be a problem. Is that a problem we have? Seems to me the appropriate response is “don’t do that, then”—just like it would be if you tried to link both qt514 and qt515 or the many other pairs of incompatible libraries that exist for good reasons in Nixpkgs.

I have that problem right now trying to build `pkgsStatic.arrow-cpp` :see_no_evil: .
