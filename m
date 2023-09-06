From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 12:09:22 +0000
Message-ID: <253610.rc1317183374@nixpkgs.nixlore.dev>
In-Reply-To: <253610@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317183374
X-GitHub-Login: ajs124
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

can you add a comment saying why you disabled the tests?
