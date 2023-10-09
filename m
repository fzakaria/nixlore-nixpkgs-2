From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.radon: init at 6.0.1
Date: Mon, 09 Oct 2023 04:26:39 +0000
Message-ID: <257044.rc1349852466@nixpkgs.nixlore.dev>
In-Reply-To: <257044.rc1349439024@nixpkgs.nixlore.dev>
References: <257044@nixpkgs.nixlore.dev> <257044.rc1349439024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257044#discussion_r1349852466
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, mando
> +, colorama
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "radon";
> +  version = "6.0.1";

This is probably an upstream bug.
How about applying this commit as a patch?
https://github.com/rubik/radon/pull/250/commits/d88d9f5651aab064b5535e3b33d923771dcceeea
