From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 08 Aug 2023 12:57:46 +0000
Message-ID: <231989.rc1287081471@nixpkgs.nixlore.dev>
In-Reply-To: <231989.rc1284673685@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.rc1284673685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1287081471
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

I reviewed and merged the other PR. so we can omit this now. I'm also going to answer your email.
