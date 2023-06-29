From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 15:01:22 +0000
Message-ID: <238777.rc1246747536@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1246721133@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1246721133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246747536
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm_es/default.nix b/pkgs/os-specific/linux/esdm_es/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "esdm_es";
> +  inherit (esdm) version;
> +
> +  inherit (esdm) src;
> +
> +  sourceRoot = "source/addon/linux_esdm_es";
> +
> +  hardeningDisable = [ "format" "pic" ];

You have a point there. It also works without this line. It is now removed.
