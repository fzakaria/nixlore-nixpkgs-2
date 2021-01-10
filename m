From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: init at 3.22a
Date: Sun, 10 Jan 2021 11:43:14 +0000
Message-ID: <108868.rc554554908@nixpkgs.nixlore.dev>
In-Reply-To: <108868.rc554446576@nixpkgs.nixlore.dev>
References: <108868@nixpkgs.nixlore.dev> <108868.rc554446576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108868#discussion_r554554908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-ozone/default.nix b/pkgs/development/tools/misc/segger-ozone/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ]
> +  + ":${stdenv.cc.cc.lib}/lib64";
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    tar xf $src -C $out

Should be about right.
