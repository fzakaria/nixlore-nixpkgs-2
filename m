From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Sat, 04 Feb 2023 01:11:26 +0000
Message-ID: <214238.rc1096433961@nixpkgs.nixlore.dev>
In-Reply-To: <214238.rc1095364246@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.rc1095364246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1096433961
X-GitHub-Login: NickCao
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

There appears to be little (not tied to kernel version) references to linuxPackages in nixpkgs. But I do find one in `pkgs/desktops/gnome/misc/gnome-applets/default.nix`, I suppose this is acceptable as long as it works.
