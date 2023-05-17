From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Wed, 17 May 2023 15:07:03 +0000
Message-ID: <220888.rc1196672292@nixpkgs.nixlore.dev>
In-Reply-To: <220888.rc1141512399@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.rc1141512399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1196672292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engines/release/default.nix b/pkgs/games/openra/engines/release/default.nix
> @@ -0,0 +1,14 @@
> +{ fetchFromGitHub }:
> +
> +rec {
> +  name = "release";
> +  version = "20230225";

After taking a second look I think we should change pname to openra, release does not make that much sense
