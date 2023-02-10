From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Fri, 10 Feb 2023 19:54:37 +0000
Message-ID: <210579.rc1103174730@nixpkgs.nixlore.dev>
In-Reply-To: <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev> <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#discussion_r1103174730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, docker
> +, docker-compose
> +, fetchFromGitHub
> +, testers
> +, ddev }:
> +
> +buildGoPackage rec {
> +  pname = "ddev";

Please use buildGoModule
