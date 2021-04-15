From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 15 Apr 2021 21:11:57 +0000
Message-ID: <116717.c820734385@nixpkgs.nixlore.dev>
In-Reply-To: <116717@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#issuecomment-820734385
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! I don't see the jdk in there, but it must be because those things depend on it.

I would say let's apply this and fix the fallout. In the worst case, some packages will have to be downgraded to jdk11 until there's a new LTS release (I think 17 will be LTS?).
