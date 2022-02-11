From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: enable build on aarch64-linux for versions 11.0+
Date: Fri, 11 Feb 2022 18:43:24 +0000
Message-ID: <158350.c1036509543@nixpkgs.nixlore.dev>
In-Reply-To: <158350@nixpkgs.nixlore.dev>
References: <158350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158350#issuecomment-1036509543
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's actually two different things going on in this PR:
1. aarch64-darwin support added
2. cudatoolkit_11_6 is added

I would actually prefer to have these be two separate PRs, but if other maintainers are ok with it then I'll go along.

Have you built these on aarch64-linux? The issue description indicates that the changes haven't been built/tested yet. Unfortunately I don't have an aarch64-linux system to test on.
