From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Mon, 07 Jun 2021 12:44:40 +0000
Message-ID: <124506.rc646552540@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.619b852559c7@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.619b852559c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r646552540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyang/default.nix b/pkgs/development/libraries/libyang/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, cmake
> +, pcre
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libyang";
> +  version = "1.0.225";

https://github.com/CESNET/libyang/releases/tag/v1.0.240
