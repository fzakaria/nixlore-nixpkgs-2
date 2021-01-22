From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 10:17:59 +0000
Message-ID: <110454.rc562529995@nixpkgs.nixlore.dev>
In-Reply-To: <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r562529995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +
> +, legacy ? false
> +, libinput
> +, libudev

libudev is undefined
