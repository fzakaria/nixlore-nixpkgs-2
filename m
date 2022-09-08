From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 16:58:14 +0000
Message-ID: <190312.rc966202286@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101076921@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966202286
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "3.23";
> +
> +  src = fetchurl {
> +    url = "http://deb.debian.org/debian/pool/main/h/hostname/hostname_${version}.tar.gz";
> +    sha256 = "sha256-vG0ZVLIoSYaf+LKmAuOfCLFwL2htS1jdeSfN61tIdu8=";
> +  };
> +
> +  outputs = ["out"];

`out` is the default output. No need to specify it explicitly.
