From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudcompare: disable qRANSAC_SD plugin to fix build
Date: Mon, 22 May 2023 05:35:09 +0000
Message-ID: <233261.rc1199975854@nixpkgs.nixlore.dev>
In-Reply-To: <233261.patch.961af3e15f7e@nixpkgs.nixlore.dev>
References: <233261@nixpkgs.nixlore.dev> <233261.patch.961af3e15f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233261#discussion_r1199975854
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
> @@ -88,7 +88,7 @@ mkDerivation rec {
>      "-DPLUGIN_STANDARD_QM3C2=ON"
>      "-DPLUGIN_STANDARD_QMPLANE=ON"
>      "-DPLUGIN_STANDARD_QPOISSON_RECON=ON"
> -    "-DPLUGIN_STANDARD_QRANSAC_SD=ON"
> +    "-DPLUGIN_STANDARD_QRANSAC_SD=OFF" # not compatible with GPL, broken on non-x86

Nit: Consider putting the comment on the previous line
