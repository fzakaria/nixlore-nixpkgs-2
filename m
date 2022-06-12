From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra: init at 0.13.3
Date: Sun, 12 Jun 2022 18:24:43 +0000
Message-ID: <176009.rc895216562@nixpkgs.nixlore.dev>
In-Reply-To: <176009.rc889672745@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev> <176009.rc889672745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009#discussion_r895216562
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/infra/default.nix b/pkgs/applications/networking/cluster/infra/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +
> +buildGo118Module rec {

infra doesn't build with `go1.17` due to using a new feature provided in `go1.18`, so this will not work.
