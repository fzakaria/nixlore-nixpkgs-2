From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBunModules: init
Date: Sat, 09 Sep 2023 18:47:35 +0000
Message-ID: <221981.c1712576499@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981#issuecomment-1712576499
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where `vendorSha256` is the calculated hash of node_modules, left this empty if don't wish to verify vendor packages' integrity by nix, e.g. if you have `bun.lockb` already, which verify and lock all packages.

Also, this isn't how FODs work at all, and the implementation doesn't provide support for something that reads the lockfile directly.
