From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Fri, 03 Feb 2023 13:05:05 +0000
Message-ID: <214238.rc1095778123@nixpkgs.nixlore.dev>
In-Reply-To: <214238.rc1095364246@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.rc1095364246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1095778123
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

I considered following that pattern, and can still move it there if necessary. Upstream is bundling their own turbostat which is being used across all kernel versions, which implies to me the specific kernel version doesn't matter.
