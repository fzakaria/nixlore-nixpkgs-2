From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.9.18 -> 2.9.19
Date: Thu, 02 Feb 2023 23:03:40 +0000
Message-ID: <213508.c1414488514@nixpkgs.nixlore.dev>
In-Reply-To: <213508@nixpkgs.nixlore.dev>
References: <213508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213508#issuecomment-1414488514
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, false alarm — I'd had some overrides for when there were python issues on aarch64-darwin, and removing them resolved the issue. Thanks for taking the time to check, anyway.

There would have been some irony to `awscli2` breaking, as I'm only upgrading because of #211787 (a fix to azure cli)… ah well, better that it is my setup that was broken.
