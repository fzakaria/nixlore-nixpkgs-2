From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 11:21:23 +0000
Message-ID: <226218.rc1169883960@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1169849250@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1169849250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1169883960
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,85 @@
> [...]
> +  mlcc = true;
> +  mlterm-menu = true;
> +  mlimgloader = true;
> +  registobmp = true;
> +  mlfc = true;
> +}
> +# Whether to enable the X window system
> +, withX11 ? stdenv.isLinux

There is the problem of discoverability of those flags too...
