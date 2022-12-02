From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: init at 6.0.2
Date: Fri, 02 Dec 2022 03:33:03 +0000
Message-ID: <203743.rc1037756351@nixpkgs.nixlore.dev>
In-Reply-To: <203743.rc1035959334@nixpkgs.nixlore.dev>
References: <203743@nixpkgs.nixlore.dev> <203743.rc1035959334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203743#discussion_r1037756351
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "yubioath-flutter";
> +  inherit src version;
> +
> +  passthru.helper = helper;
> +
> +  vendorHash = vendorHashes."${stdenv.system}";
> +
> +  prePatch = ''

Sure, why not.
