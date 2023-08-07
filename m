From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Mon, 07 Aug 2023 03:15:38 +0000
Message-ID: <231989.rc1285340993@nixpkgs.nixlore.dev>
In-Reply-To: <231989.rc1284673261@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.rc1284673261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1285340993
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cross-platform Python bindings for the NI GPIB and linux-gpib C interfaces";
> +    longDescription = ''
> +      To utilize the installed GPIB library and access GPIB devices, the required shared library
> +      files must be located in the following directories:
> +
> +      For Windows: c:\\windows\\system32\\gpib-32.dll

This description will be omitted once `linux-gpib` package is merge at PR #245677 and path is fixed.
