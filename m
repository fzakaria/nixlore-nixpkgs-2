From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-systray: init at 2022-10-19
Date: Sat, 04 Mar 2023 15:08:42 +0000
Message-ID: <219502.rc1125485783@nixpkgs.nixlore.dev>
In-Reply-To: <219502.patch.527b33658833@nixpkgs.nixlore.dev>
References: <219502@nixpkgs.nixlore.dev> <219502.patch.527b33658833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219502#discussion_r1125485783
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tailscale-systray/default.nix b/pkgs/applications/misc/tailscale-systray/default.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, lib, buildGoModule, fetchFromGitHub, ... }:

Please add those packages as input directly.
