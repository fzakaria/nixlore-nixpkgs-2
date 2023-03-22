From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 22:33:59 +0000
Message-ID: <222537.rc1145474871@nixpkgs.nixlore.dev>
In-Reply-To: <222537.rc1145467416@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.rc1145467416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1145474871
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/updfparser/default.nix b/pkgs/development/libraries/updfparser/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "updfparser";
> +  version = "unstable-2023-01-10";
> +  rev = "a421098";

done
