From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack: Screensharing broken (4.33.84/4.33.90)
Date: Tue, 12 Sep 2023 10:16:53 +0000
Message-ID: <254522.c1715427523@nixpkgs.nixlore.dev>
In-Reply-To: <254522@nixpkgs.nixlore.dev>
References: <254522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254522#issuecomment-1715427523
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, cherry-picking [this](https://github.com/NixOS/nixpkgs/commit/acdede901e1ff4e6afaf3d117c79de5818b6b338) commit to my nixpkgs-unstable checkout solves the issue. Would leave it open for others having problems until it lands in unstable - just side node (not relevant for me) can't open Help -> About anymore after update (when I wanted to check version)
