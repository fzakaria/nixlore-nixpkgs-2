From: "mairs8" <mairs8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 04 Nov 2023 10:52:43 +0000
Message-ID: <105910.c1793410930@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1793410930
X-GitHub-Login: mairs8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i thought that switching to specific generation is acheived by: `/nix/var/nix/profiles/system-N-link/bin/switch-to-configuration switch` where `N` is the generation to switch to.

Is this thread about adding a more convenient syntax, for example to switch to generation 5: `nixos-rebuild switch --rollback 5` ?
