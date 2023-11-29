From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Wed, 29 Nov 2023 19:31:15 +0000
Message-ID: <253235.c1832572644@nixpkgs.nixlore.dev>
In-Reply-To: <253235@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#issuecomment-1832572644
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carloaromando:

> @chrisportela I tried to build this `coder` version on my `x86_64-darwin` machine but it fails with this log:

It seems like the change purposed above is needed to re-export the ESBUILD path. During my testing I don't think I needed it, but this PR has been open for a while. I am going to find some time to look at this PR more closely again.
