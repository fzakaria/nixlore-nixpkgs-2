From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: get rid of aarch64-darwin.nix
Date: Mon, 25 Jul 2022 22:05:59 +0000
Message-ID: <182254.c1194689598@nixpkgs.nixlore.dev>
In-Reply-To: <182254@nixpkgs.nixlore.dev>
References: <182254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182254#issuecomment-1194689598
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtiff.tests` reveals no new failures for me on macos 12.4 aarch64, but this will probably need to be rebased to staging (using the technique outlined in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging). The automatic rebuild counter labels don't seem to assess darwin aarch64, but if they did you'd see this causing >500 rebuilds.
