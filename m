From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimserver: add perlPackages.NetHTTPSNB as a dependency
Date: Wed, 13 Jan 2021 17:58:11 +0000
Message-ID: <109299.c759618076@nixpkgs.nixlore.dev>
In-Reply-To: <109299@nixpkgs.nixlore.dev>
References: <109299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109299#issuecomment-759618076
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change by rebasing it onto `nixos-unstable` (`git rebase --onto origin/nixos-unstable HEAD~2`) and performing `nixos-rebuild -I "nixpkgs=$(pwd)" switch`, after which the "Plugins" tab in the server's settings menu correctly displayed downloadable plugins.
