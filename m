From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdbscan: Patch out runtime Cython dependency
Date: Fri, 30 Sep 2022 17:47:38 +0000
Message-ID: <193719.c1263850061@nixpkgs.nixlore.dev>
In-Reply-To: <193719@nixpkgs.nixlore.dev>
References: <193719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193719#issuecomment-1263850061
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While converting my internal project to use the hook, I discovered some more flaky tests. I reported them upstream and added a commit here disabling them.
