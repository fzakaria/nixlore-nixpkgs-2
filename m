From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Wed, 13 Sep 2023 21:24:04 +0000
Message-ID: <254714.rc1325091780@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1324285178@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1324285178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1325091780
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    ln -s ${fxload}/bin/fxload $out/sbin/fxload
> +    source ./install.sh
> +  '';
> +
> +  uninstallPhase = ''

run the install.sh script of the sdk.... i do that after patching it
