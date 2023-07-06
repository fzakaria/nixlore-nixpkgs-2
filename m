From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Thu, 06 Jul 2023 20:42:53 +0000
Message-ID: <238378.rc1254898700@nixpkgs.nixlore.dev>
In-Reply-To: <238378.r1517276544@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.r1517276544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1254898700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/omorfi-python.nix b/pkgs/applications/misc/omorfi/omorfi-python.nix
> @@ -0,0 +1,23 @@
> +{ python3Packages
> +, lib
> +, hfst-python
> +, omorfi
> +}:
> +
> +python3Packages.buildPythonPackage {

This should also be moved to python modules
