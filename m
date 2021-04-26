From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.29
Date: Mon, 26 Apr 2021 09:43:13 +0000
Message-ID: <120695.rc620137437@nixpkgs.nixlore.dev>
In-Reply-To: <120695.rc620017240@nixpkgs.nixlore.dev>
References: <120695@nixpkgs.nixlore.dev> <120695.rc620017240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120695#discussion_r620137437
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gsocket/default.nix b/pkgs/tools/networking/gsocket/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gsocket";
> +  version = "v1.4.29";

Commit title should also be changed to exclude the v:

- `gsocket: init at 1.4.29`
