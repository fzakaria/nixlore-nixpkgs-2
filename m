From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sat, 24 Dec 2022 14:15:20 +0000
Message-ID: <207534.rc1056827484@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.7664296eed31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1056827484
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eglexternalplatform/default.nix b/pkgs/development/libraries/eglexternalplatform/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

Does this package need a C compiler? If not, then use stdenvNoCC
