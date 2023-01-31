From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Tue, 31 Jan 2023 03:04:47 +0000
Message-ID: <162385.c1409673795@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1409673795
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arp failure is really strange: nix build multiple time (<5) and it pass locally and when I try to debug it doesn't happen in multiple run. Do you know how to enter the sandbox ? I see sandbox-exec but I don't see where is the profile used.
