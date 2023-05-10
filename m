From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 07:40:46 +0000
Message-ID: <231019.rc1189483062@nixpkgs.nixlore.dev>
In-Reply-To: <231019.patch.459643f5d231@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.patch.459643f5d231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189483062
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +          --build i686-pc-linux-gnu \
> +          --host i686-pc-linux-gnu \
> +          CC="${tinycc-mes}/bin/tcc -static" \
> +          ac_cv_func_dup=no
> +    - `ac_cv_func_dup` disabled as mes-libc doesn't implement tmpfile()
> +
> +    The output src/config.h was then manually filtered, removing definitions that
> +    didn't have uses in the source code

How many were removed? Few enough to list perhaps?
