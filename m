From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammaray: init at 2.11.3
Date: Sat, 01 Apr 2023 19:21:00 +0000
Message-ID: <221141.rc1155158927@nixpkgs.nixlore.dev>
In-Reply-To: <221141.rc1154948164@nixpkgs.nixlore.dev>
References: <221141@nixpkgs.nixlore.dev> <221141.rc1154948164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221141#discussion_r1155158927
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gammaray/default.nix b/pkgs/development/tools/gammaray/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, wrapQtAppsHook
> +, wayland
> +, elfutils
> +, libbfd
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "GammaRay";

update in https://github.com/NixOS/nixpkgs/pull/224265
