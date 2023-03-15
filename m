From: "FrnkPsycho" <FrnkPsycho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Wed, 15 Mar 2023 07:08:54 +0000
Message-ID: <220990.c1469461013@nixpkgs.nixlore.dev>
In-Reply-To: <220990@nixpkgs.nixlore.dev>
References: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990#issuecomment-1469461013
X-GitHub-Login: FrnkPsycho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try `ulimit -n 65535`
I have the same issue when building too much package at the same time, this worked for me.
