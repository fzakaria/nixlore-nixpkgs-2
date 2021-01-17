From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Sun, 17 Jan 2021 15:41:01 +0000
Message-ID: <109639.rc559198538@nixpkgs.nixlore.dev>
In-Reply-To: <109639.rc559197666@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev> <109639.rc559197666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#discussion_r559198538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/qmk/firmware.nix b/pkgs/development/misc/qmk/firmware.nix
> @@ -0,0 +1,68 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-Wno-error";
> +
> +  doCheck = true;
> +
> +  checkTarget = "test:all";
> +
> +  installPhase = ''
> +    mkdir $out

Seriously I don't know. I just rewrote the expression, but when I tried to test it, the GCC cross compiler didn't compile.
