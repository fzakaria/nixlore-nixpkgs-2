From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Fri, 22 Sep 2023 14:41:26 +0000
Message-ID: <254309.rc1334476477@nixpkgs.nixlore.dev>
In-Reply-To: <254309.rc1330103975@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.rc1330103975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1334476477
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -290,3 +290,5 @@ The module update takes care of the new config syntax and the data itself (user
>    ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
>    can automatically format the root device by setting
>    `virtualisation.fileSystems."/".autoFormat = true;`.
> +
> +- `python3.pkgs.flitBuildHook` has been removed. Use `flit-core` and `format = "pyproject"` instead.

Please elaborate
