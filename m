From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdevd: init at 0.1.3.0
Date: Sun, 11 Apr 2021 10:19:19 +0000
Message-ID: <119093.rc611165112@nixpkgs.nixlore.dev>
In-Reply-To: <119093.rc611159561@nixpkgs.nixlore.dev>
References: <119093@nixpkgs.nixlore.dev> <119093.rc611159561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119093#discussion_r611165112
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdevd/default.nix b/pkgs/os-specific/linux/mdevd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "mdevd";
> +  version = "0.1.3.0";
> +  sha256 = "0spvw27xxd0m6j8bl8xysmgsx18fl769smr6dsh25s2d5h3sp2dy";
> +
> +  description = "mdev-compatible Linux hotplug manager daemon";
> +  platforms = lib.platforms.linux;
> +
> +  outputs = [ "bin" "out" "dev" "doc" ];

Ah yeah, makes sense, was just a bit confused by the empty output since I expected at least nix-support to end up there and the generic Makefile of mdevd.
