From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zpool-auto-expand-partitions: init at 0.1.0, update auto-expand service
Date: Fri, 08 Apr 2022 13:22:46 +0000
Message-ID: <166130.rc846106849@nixpkgs.nixlore.dev>
In-Reply-To: <166130.patch.16543b630a58@nixpkgs.nixlore.dev>
References: <166130@nixpkgs.nixlore.dev> <166130.patch.16543b630a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166130#discussion_r846106849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/zpool-auto-expand-partitions/default.nix b/pkgs/tools/filesystems/zpool-auto-expand-partitions/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "zpool-auto-expand-partitions";
> +    rev = "v${version}";
> +    hash = "sha256-LA6YO6vv7VCXwFfayQVxVR80niSCo89sG0hqh0wDEh8=";
> +  };
> +
> +  cargoHash = "sha256-5v0fqp8aro+QD/f5VudMREc8RvKQapNAoArcCKMN1Sw=";
> +
> +  preBuild = ''

Patching should be done in postPatch.
