From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/frameworks: 5.106 -> 5.107
Date: Sat, 10 Jun 2023 13:08:05 +0000
Message-ID: <236997.r1473410705@nixpkgs.nixlore.dev>
In-Reply-To: <236997@nixpkgs.nixlore.dev>
References: <236997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236997#pullrequestreview-1473410705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I'm fairly sure the mlterm commit will not be needed after https://github.com/NixOS/nixpkgs/pull/236082 will land in `master`. Besides that, how do all of the commits are related to each other? Perhaps you can separate them to different PRs? also, I think the `kde/frameworks` commit should go through staging, as it triggers many rebuilds.
