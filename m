From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Sun, 11 Jun 2023 23:21:21 +0000
Message-ID: <236761.rc1225952056@nixpkgs.nixlore.dev>
In-Reply-To: <236761.rc1223854319@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.rc1223854319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1225952056
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,23 @@
> +{ python3, lib, fetchFromGitea }:

Future diffs will be better-looking: Adding a new input will add a new green line, removing an input will generate a new red line.

On the other hand, your method will add a new green and a new red line at each new modification.
