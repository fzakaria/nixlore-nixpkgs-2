From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add missing tests
Date: Sun, 23 Jan 2022 20:20:22 +0000
Message-ID: <156314.c1019559554@nixpkgs.nixlore.dev>
In-Reply-To: <156314@nixpkgs.nixlore.dev>
References: <156314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156314#issuecomment-1019559554
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Links from all packages to the tests are added.

Interestingly some packages already referred to tests which were not present in `nixosTests`:

https://github.com/NixOS/nixpkgs/blob/8f3c7d0ae3cd8e0590cdde598a3cb4d062d62812/pkgs/applications/networking/sync/rsync/default.nix#L62

https://github.com/NixOS/nixpkgs/blob/8f3c7d0ae3cd8e0590cdde598a3cb4d062d62812/pkgs/servers/gemini/molly-brown/default.nix#L18

https://github.com/NixOS/nixpkgs/blob/8f3c7d0ae3cd8e0590cdde598a3cb4d062d62812/pkgs/games/teeworlds/default.nix#L40
