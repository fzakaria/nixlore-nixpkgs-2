From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] try: init at 0.1.0
Date: Mon, 26 Jun 2023 15:00:19 +0000
Message-ID: <239665.rc1242339984@nixpkgs.nixlore.dev>
In-Reply-To: <239665.rc1241170815@nixpkgs.nixlore.dev>
References: <239665@nixpkgs.nixlore.dev> <239665.rc1241170815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239665#discussion_r1242339984
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/try/default.nix b/pkgs/tools/admin/try/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenvNoCC, lib, bash, fetchFromGitHub, fuse-overlayfs, util-linux, makeWrapper }:
> +stdenvNoCC.mkDerivation rec{
> +  pname = "try";
> +  version = "unstable-2023-06-25";

https://github.com/binpash/try/releases/tag/v0.1.0
