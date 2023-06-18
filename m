From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 18 Jun 2023 12:55:31 +0000
Message-ID: <238378.rc1233276846@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1233276846
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40805,4 +40805,16 @@ with pkgs;
> [...]
> +
> +  hfst-python = python3Packages.callPackage ../applications/misc/omorfi/hfst-python.nix { };
> +
> +  omorfi = callPackage ../applications/misc/omorfi/omorfi.nix { };
> +
> +  omorfi-python = python3Packages.callPackage ../applications/misc/omorfi/omorfi-python.nix { };
> +
> +  libvoikko = callPackage ../applications/misc/omorfi/libvoikko.nix { };

The same here, move to `development/libraries/libvoikko`.
