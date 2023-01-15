From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Sun, 15 Jan 2023 10:44:14 +0000
Message-ID: <210812.r1249183683@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#pullrequestreview-1249183683
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not super happy about the bind mount thing but I don't see a better way.

Could you rebase on master and change

https://github.com/NixOS/nixpkgs/blob/2d798b38ac8473e7cc6a3d4b38d7651cbd56fda5/nixos/tests/installer.nix#L52

to a relative path?
