From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Thu, 10 Feb 2022 13:05:25 +0000
Message-ID: <158411.c1034899635@nixpkgs.nixlore.dev>
In-Reply-To: <158411@nixpkgs.nixlore.dev>
References: <158411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158411#issuecomment-1034899635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue https://github.com/NixOS/nixpkgs/issues/103997.

This causes 73 rebuilds per platform which is nothing to worry about and under normal circumstances this is cached in less than a day and if hydra is less busy in a few hours.

This is not done to create conflicts on purpose or annoy people and I don't like that contributors are accused of this.

There is no reason to revert anything here unless something regressed. Shouldn't that have been catched by an eval error? If so we should consider if it is easily fixable and add a test for it to prevent similar issues in the future.
