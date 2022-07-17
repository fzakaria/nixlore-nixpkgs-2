From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 18:55:54 +0000
Message-ID: <181863.rc922882070@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041171413@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041171413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r922882070
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    mkdir -p $out
> +    rsync -a $src/ $out/
> +    chmod +w $out
> +    # Patch binaries.
> +    interpreter=$(echo ${pkgs.glibc.out}/lib/ld-linux*.so.2)
> +    libCairo=$out/eclipse/libcairo-swt.so
> +    ls -l $out/rcptt
> +    find $out -name rcptt

This doesn't do anything.
