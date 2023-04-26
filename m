From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set nixpkgs=${pkgs.path} when in pure eval mode
Date: Wed, 26 Apr 2023 16:02:44 +0000
Message-ID: <227910.c1523672776@nixpkgs.nixlore.dev>
In-Reply-To: <227910@nixpkgs.nixlore.dev>
References: <227910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227910#issuecomment-1523672776
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes That might be a nice approach actually. But that doesn't tell us if the user's nixosConfiguration that they're building is actually from a Flake, which is really what I'm trying to achieve.
