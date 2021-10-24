From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-runner: Fix thread cleanup
Date: Sun, 24 Oct 2021 07:31:39 +0000
Message-ID: <142675.c950275952@nixpkgs.nixlore.dev>
In-Reply-To: <142675@nixpkgs.nixlore.dev>
References: <142675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142675#issuecomment-950275952
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw. while we have a nice defined `with` resource cleanup now, we should also remove the `atexit` handling part as it is redundant now: https://github.com/NixOS/nixpkgs/blob/ac46ada9e74476e0e7610fb73fd8640c47374300/nixos/lib/test-driver/test-driver.py#L1131
