From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libctl: init at 4.5.1
Date: Wed, 16 Mar 2022 16:23:02 +0000
Message-ID: <164369.rc828210586@nixpkgs.nixlore.dev>
In-Reply-To: <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
References: <164369@nixpkgs.nixlore.dev> <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164369#discussion_r828210586
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libctl/default.nix b/pkgs/development/libraries/libctl/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, guile
> +, pkg-config

`gfortran` is missing here now. This is why the test fails. Please add it.
