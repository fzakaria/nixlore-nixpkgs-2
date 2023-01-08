From: "wesleyjrz" <wesleyjrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lukesmithxyz-bible-kjv: init at unstable-2022-06-01
Date: Sun, 08 Jan 2023 23:20:17 +0000
Message-ID: <209738.rc1064219165@nixpkgs.nixlore.dev>
In-Reply-To: <209738.rc1064213518@nixpkgs.nixlore.dev>
References: <209738@nixpkgs.nixlore.dev> <209738.rc1064213518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209738#discussion_r1064219165
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix b/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix
> @@ -0,0 +1,29 @@
> [...]
> +, pkgs
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lukesmithxyz-bible-kjv";
> +  version = "stable=2022-06-01";

okay.
