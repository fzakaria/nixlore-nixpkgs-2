From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sat, 12 Jun 2021 14:49:38 +0000
Message-ID: <126640.rc650400598@nixpkgs.nixlore.dev>
In-Reply-To: <126640.rc650378558@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.rc650378558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650400598
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hyprspace/default.nix b/pkgs/applications/networking/hyprspace/default.nix
> @@ -0,0 +1,27 @@
> +{ iproute2mac ? null, lib, stdenv, buildGoModule, fetchFromGitHub }:

It complains that it doesn't exist on linux.
