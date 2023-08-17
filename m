From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.ecs-logging: 2.0.2 -> 2.1.0
Date: Thu, 17 Aug 2023 20:11:22 +0000
Message-ID: <249728.r1583395046@nixpkgs.nixlore.dev>
In-Reply-To: <249728@nixpkgs.nixlore.dev>
References: <249728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249728#pullrequestreview-1583395046
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :heavy_check_mark:

Just 2 builds which are already failing on Hydra on the master branch.

Result of `nixpkgs-review pr 249728` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- elasticsearch-curator: log was empty
- python311Packages.elastic-apm: log was empty

  2 packages failed to build and are new build failures:

- elasticsearch-curator.dist: log was empty
- python311Packages.elastic-apm.dist: log was empty

6 packages built:

- python310Packages.ecs-logging
- python310Packages.ecs-logging.dist
- python310Packages.elastic-apm
- python310Packages.elastic-apm.dist
- python311Packages.ecs-logging
- python311Packages.ecs-logging.dist

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
