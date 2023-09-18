From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.tinycc-musl: init at 0.9.27
Date: Mon, 18 Sep 2023 06:52:04 +0000
Message-ID: <255797.rc1328304778@nixpkgs.nixlore.dev>
In-Reply-To: <255797.patch.1340efd49058@nixpkgs.nixlore.dev>
References: <255797@nixpkgs.nixlore.dev> <255797.patch.1340efd49058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255797#discussion_r1328304778
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -144,9 +144,14 @@ lib.makeScope
>      mes = lib.recurseIntoAttrs (callPackage ./mes { });
>      mes-libc = callPackage ./mes/libc.nix { };
>  
> +    musl11 = callPackage ./musl/1.1.nix {
> +      bash = bash_2_05;

Btw Have you considered using busybox?
