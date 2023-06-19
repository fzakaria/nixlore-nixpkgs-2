From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 19 Jun 2023 22:39:51 +0000
Message-ID: <238378.rc1234531620@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1234531620
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40805,4 +40805,16 @@ with pkgs;
> [...]
> +
> +  hfst = callPackage ../development/libraries/hfst/hfst.nix { };
> +
> +  hfst-python = python3Packages.callPackage ../development/libraries/hfst/hfst-python.nix { };
> +
> +  hfst-ospell = callPackage ../applications/misc/hfst-ospell/default.nix { };
> +
> +  omorfi = callPackage ../applications/misc/omorfi/omorfi.nix { };

Please rename omorfi.nix to default.nix
```suggestion
  omorfi = callPackage ../applications/misc/omorfi { };
```
