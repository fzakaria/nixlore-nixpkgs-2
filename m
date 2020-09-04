From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 04 Sep 2020 11:56:18 +0000
Message-ID: <96514.rc483569691@nixpkgs.nixlore.dev>
In-Reply-To: <96514.rc483343141@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev> <96514.rc483343141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#discussion_r483569691
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +let
> +  version = "1.0.1";
> +  sha256 = "0qkgkkjy1isv6ws6hrcal75dxjz98rpnvqbm7agdcc6yv0c17wwh";
> +in
> +stdenv.mkDerivation {
> +  name = "system76-io-module-${version}-${kernel.version}";
> +
> +  passthru.moduleName = "system76_io";

ok.
