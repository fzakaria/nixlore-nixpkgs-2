From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfpgaloader: init at 0.2.1
Date: Thu, 11 Feb 2021 02:41:07 +0000
Message-ID: <112618.rc574221549@nixpkgs.nixlore.dev>
In-Reply-To: <112618.patch.206dcee07dd5@nixpkgs.nixlore.dev>
References: <112618@nixpkgs.nixlore.dev> <112618.patch.206dcee07dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112618#discussion_r574221549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/openfpgaloader/default.nix b/pkgs/development/tools/misc/openfpgaloader/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, libftdi1
> +, libusb

```suggestion
, libusb1
```

According to top-level and aliases nix this should be right.
