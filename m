From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 23:23:58 +0000
Message-ID: <253610.rc1317923223@nixpkgs.nixlore.dev>
In-Reply-To: <253610.rc1317183374@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.rc1317183374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317923223
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zeronsd/default.nix b/pkgs/servers/zeronsd/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustfmt
> +  ];
> +
> +  RUSTFMT = "${rustfmt}/bin/rustfmt";
> +
> +  doCheck = false;

Done. The Integration tests create test networks via the central API, and thus need a API token which we don't have at this point.
