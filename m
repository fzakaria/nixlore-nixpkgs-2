From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 26 Feb 2021 11:18:25 +0000
Message-ID: <105910.c786585464@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-786585464
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `column` binary is from `util-linux`, right? Can you add `util-linux` as dependency [here](https://github.com/NixOS/nixpkgs/blob/ea6cac67219731b5afddcfc86f9a72b86526db22/pkgs/os-specific/linux/nixos-rebuild/default.nix#L21)?
