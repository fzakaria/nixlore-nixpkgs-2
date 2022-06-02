From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Thu, 02 Jun 2022 18:55:10 +0000
Message-ID: <175879.c1145204907@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1145204907
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it didn't build even in the CI of [the PR](https://github.com/NixOS/nixpkgs/pull/174577): https://github.com/NixOS/nixpkgs/runs/6600470760

But, we already have a new version: https://github.com/zen-kernel/zen-kernel/releases/tag/v5.18.1-zen1

Cc @andrevmatos (since you're always the one to bump it)
