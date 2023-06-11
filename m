From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Sun, 11 Jun 2023 23:59:01 +0000
Message-ID: <236761.rc1225961760@nixpkgs.nixlore.dev>
In-Reply-To: <236761.rc1223854319@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.rc1223854319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1225961760
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,23 @@
> +{ python3, lib, fetchFromGitea }:

Ah this makes a lot of sense after seeing `nixpkgs-fmt` putting the commas at the *start* of the lines when I do this, too.

Thank you! It seems I'm a little rusty, but also [I've never had you before](https://github.com/NixOS/nixpkgs/pulls?q=reviewed-by%3AAndersonTorres+author%3Ackiee+), so hi! :P

(feel free to resolve this, leaving it open for visibility)
