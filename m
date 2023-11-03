From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meletrix-udev-rules: init at 0-unstable-2023-10-20
Date: Fri, 03 Nov 2023 12:00:16 +0000
Message-ID: <253670.rc1381573355@nixpkgs.nixlore.dev>
In-Reply-To: <253670.patch.7ec346e1c1eb@nixpkgs.nixlore.dev>
References: <253670@nixpkgs.nixlore.dev> <253670.patch.7ec346e1c1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253670#discussion_r1381573355
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meletrix-udev-rules/package.nix b/pkgs/by-name/me/meletrix-udev-rules/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "meletrix-udev-rules";
> +  version = "unstable-2023-09-06";

There were some changes a few days ago (20th october)
