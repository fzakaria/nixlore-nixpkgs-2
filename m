From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_15: build with support for zstd compression
Date: Thu, 24 Nov 2022 21:30:25 +0000
Message-ID: <202471.c1326847751@nixpkgs.nixlore.dev>
In-Reply-To: <202471@nixpkgs.nixlore.dev>
References: <202471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202471#issuecomment-1326847751
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No you can switch it using these instructions https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging

The problem with targeting changes at staging is it makes it a lot more painful for reviewers as there are much more rebuilds needed, so we tend to reserve this for when there are >500 rebuilds (or if it e.g. depends on changes already in staging).
