From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: init at unstable-2021-12-02
Date: Wed, 08 Dec 2021 02:37:05 +0000
Message-ID: <149501.rc764506439@nixpkgs.nixlore.dev>
In-Reply-To: <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
References: <149501@nixpkgs.nixlore.dev> <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149501#discussion_r764506439
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    stripRoot = false;
> +  }).overrideAttrs (old: {
> +    nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
> +  });
> +in
> +stdenv.mkDerivation rec {
> +  pname = "SpaceCadetPinball";
> +  version = "389122182e34f9b37d5476b797bb7b7b4d217f51";

Please use the `unstable-YYYY-MM-DD` format.

https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md#package-naming-sec-package-naming
