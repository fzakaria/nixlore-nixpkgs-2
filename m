From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Sat, 04 Feb 2023 23:50:07 +0000
Message-ID: <214238.rc1096600564@nixpkgs.nixlore.dev>
In-Reply-To: <214238.rc1095364246@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.rc1095364246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1096600564
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      inputs = [
> +        acpica-tools
> +        bc
> +        coreutils
> +        gawk
> +        gnugrep
> +        gnused
> +        linuxPackages.turbostat

Yeah, not much prior art on this. It does build and work as-is in my testing, so I would vote for leaving it standalone rather than putting under every kernel version.
