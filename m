From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Sat, 04 Feb 2023 23:49:05 +0000
Message-ID: <214238.rc1096600507@nixpkgs.nixlore.dev>
In-Reply-To: <214238.rc1096437386@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.rc1096437386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1096600507
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +        linuxPackages.turbostat
> +        pciutils
> +        powertop
> +        util-linux
> +        xorg.xset
> +        xxd
> +      ];
> +      fake.external = ["sudo"];

Removed the sudo call and xxd resholved now.
