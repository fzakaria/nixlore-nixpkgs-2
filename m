From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ponyc: update to 0.37.0
Date: Wed, 23 Sep 2020 15:36:45 +0000
Message-ID: <98568.c697557101@nixpkgs.nixlore.dev>
In-Reply-To: <98568@nixpkgs.nixlore.dev>
References: <98568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98568#issuecomment-697557101
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way we can use the already in-tree expressions for `gtest`/`gbenchmark`?
> Not sure if optimal for this case, but I wonder if it would simplify these changes, any.

I actually tried that originally as I wanted to reduce the amount of work I had to do.  I was not successful in pulling it in successfully.  That very well may be due to my lack of knowledge of cmake, but I spent several hours in the attempt.

I consoled myself by reminding myself that it never exits the build process.
