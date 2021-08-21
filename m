From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: Init at 0.2.8
Date: Sat, 21 Aug 2021 13:19:31 +0000
Message-ID: <134407.rc693354026@nixpkgs.nixlore.dev>
In-Reply-To: <134407.patch.dcddbb959a2d@nixpkgs.nixlore.dev>
References: <134407@nixpkgs.nixlore.dev> <134407.patch.dcddbb959a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134407#discussion_r693354026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchurl, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "woeusb-ng";
> +  version = "0.2.8";
> +
> +  doCheck = false;

Why? This also should be under propagatedBuildInputs.
