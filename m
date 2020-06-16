From: "nilp0inter" <nilp0inter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiimms-iso-tools: init at 3.02a
Date: Tue, 16 Jun 2020 15:02:46 +0000
Message-ID: <90324.rc440921850@nixpkgs.nixlore.dev>
In-Reply-To: <90324.rc440837374@nixpkgs.nixlore.dev>
References: <90324@nixpkgs.nixlore.dev> <90324.rc440837374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90324#discussion_r440921850
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wiimms-iso-tools/default.nix b/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
> +
> +  configurePhase = ''
> +    INSTALL_PATH="$out" ./setup.sh
> +  '';
> +
> +  buildFlags = [ "INSTALL_PATH=$(out)" ];

I already tested it. It's not necessary. 🤩

I am amending the patch and force-pushing it.
