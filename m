From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 22 Jan 2026 12:22:01 +0000
Message-ID: <171666.rc2716682179@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.772becb11f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2716682179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace prog/sensors/Module.mk --replace 'lib/$(LIBSHBASENAME)' ""
>    '';
>  
> +  outputs = [ "out" "dev" "man" ];

Already done.
