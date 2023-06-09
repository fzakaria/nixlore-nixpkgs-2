From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.9.1 -> 1.10.0
Date: Fri, 09 Jun 2023 21:02:39 +0000
Message-ID: <236345.c1585126059@nixpkgs.nixlore.dev>
In-Reply-To: <236345@nixpkgs.nixlore.dev>
References: <236345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236345#issuecomment-1585126059
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, since `v1.10.0`, LocalSend also provides `.tar.gz` and `.deb` binaries.
> 
> Since those are more lightweight, maybe we can use them instead?

I think this sounds like a great idea, but is a bigger change than I'm currently ready to tackle. I'd be happy to test if someone else makes progress though.

> Fix build:

Thank you, I've verified this fixes the build on Linux and marked it ready for review.
