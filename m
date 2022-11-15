From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 15 Nov 2022 13:36:14 +0000
Message-ID: <200788.r1180851840@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#pullrequestreview-1180851840
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran the resulting binary on an existing project (without a `turbo.json`) and subsequent builds are taking about the same time. Is this to be expected? 
```fish
𝝺 ~/.cache/nixpkgs-review/pr-200788/results/turbo/bin/turbo build
• Running build
• Remote caching disabled
build: cache bypass, force executing 8e0d1bd8a20c93cd
build: yarn run v1.22.19
```
