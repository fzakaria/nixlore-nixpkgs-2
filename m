From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Thu, 26 Jan 2023 14:53:02 +0000
Message-ID: <210449.rc1087952916@nixpkgs.nixlore.dev>
In-Reply-To: <210449.r1271202507@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev> <210449.r1271202507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#discussion_r1087952916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hfsprogs/default.nix b/pkgs/tools/filesystems/hfsprogs/default.nix
> @@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
>        sha256 = "62d9b8599c66ebffbc57ce5d776e20b41341130d9b27341d63bda08460ebde7c";
>      })
>      (fetchurl {
> -      url = "https://opensource.apple.com/tarballs/diskdev_cmds/diskdev_cmds-${version}.tar.gz";
> -      sha256 = "74c9aeca899ed7f4bf155c65fc45bf0f250c0f6d57360ea953b1d536d9aa45e6";
> +      url = "https://github.com/apple-oss-distributions/diskdev_cmds/archive/refs/tags/diskdev_cmds-${version}.tar.gz";

Same here
