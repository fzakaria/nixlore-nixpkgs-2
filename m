From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Fri, 04 Aug 2023 17:17:25 +0000
Message-ID: <231989.rc1284673685@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1284673685
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      To utilize the installed GPIB library and access GPIB devices, the required shared library
> +      files must be located in the following directories:
> +
> +      For Windows: c:\\windows\\system32\\gpib-32.dll
> +
> +      For Linux: /usr/lib/libgpib.so.0 or
> +      /usr/lib/local/libgpib.so.0

can you not package that for linux aswell and use patchelf on the library to fix the paths?
