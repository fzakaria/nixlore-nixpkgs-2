From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timew-sync-server: init at 1.0.0
Date: Sat, 08 May 2021 20:52:10 +0000
Message-ID: <122168.rc628795261@nixpkgs.nixlore.dev>
In-Reply-To: <122168.patch.d7e62a766cf6@nixpkgs.nixlore.dev>
References: <122168@nixpkgs.nixlore.dev> <122168.patch.d7e62a766cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122168#discussion_r628795261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-server/default.nix b/pkgs/applications/misc/timew-sync-server/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Please use buildGoModule.
