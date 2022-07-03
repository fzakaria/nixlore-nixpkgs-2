From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: declare private dependencies for static linking
Date: Sun, 03 Jul 2022 22:45:43 +0000
Message-ID: <180045.rc912545770@nixpkgs.nixlore.dev>
In-Reply-To: <180045.patch.5eb91b5fd583@nixpkgs.nixlore.dev>
References: <180045@nixpkgs.nixlore.dev> <180045.patch.5eb91b5fd583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180045#discussion_r912545770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # Disable 4 test cases that fail in a sandbox
> -  patches = [ ./disable-failing-tests.patch ];
> +  patches = [ ./disable-failing-tests.patch ./mr366-static-link.patch ];

Would be good to link to the upstream MR (and maybe even fetchpatch from it).
