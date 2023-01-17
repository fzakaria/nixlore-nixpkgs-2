From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] aflplusplus: 2.64c -> 4.05c
Date: Tue, 17 Jan 2023 06:39:08 +0000
Message-ID: <211189.c1384902541@nixpkgs.nixlore.dev>
In-Reply-To: <211189@nixpkgs.nixlore.dev>
References: <211189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211189#issuecomment-1384902541
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping maintainers: @Mindavi @risicle

Hi! I've mostly updated afl to 4.05c, and haven't really tested it too much. The test-suite almost works, but there's some breakage in cmocka related unit tests, as well as tests using afl-cmin.bash (those just need some patching).

I have run out of time to work on this as it took longer than expected, however I am posting it here as a starting point at least.

I have sent y'all collaborator invites to my nixpkgs fork, in case you would like to continue this work.
