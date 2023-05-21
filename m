From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuid2cpuflags: init at version 12
Date: Sun, 21 May 2023 14:03:44 +0000
Message-ID: <233195.rc1199772870@nixpkgs.nixlore.dev>
In-Reply-To: <233195.patch.4046ed0398df@nixpkgs.nixlore.dev>
References: <233195@nixpkgs.nixlore.dev> <233195.patch.4046ed0398df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233195#discussion_r1199772870
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuid2cpuflags/default.nix b/pkgs/os-specific/linux/cpuid2cpuflags/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/projg2/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
> +    sha256 = "sha256-nTf6BDFqNgFqoUuebbnbEgF7/F+gY93n5noY5NSHk9I=";
> +  };
> +
> +  meta = src.meta // {

Please do not use this pattern (even if it's neat) so we can quickly look at a glance the homepage, etc (statically).
