From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sat, 12 Jun 2021 10:50:44 +0000
Message-ID: <126640.rc650378558@nixpkgs.nixlore.dev>
In-Reply-To: <126640.patch.b20262a00f47@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.patch.b20262a00f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650378558
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hyprspace/default.nix b/pkgs/applications/networking/hyprspace/default.nix
> @@ -0,0 +1,27 @@
> +{ iproute2mac ? null, lib, stdenv, buildGoModule, fetchFromGitHub }:

why the null as the default?
Why not have just have the propagatedBuildInputs be optional on darwin, just like you have.
