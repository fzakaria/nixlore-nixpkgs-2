From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Fri, 16 Dec 2022 00:45:29 +0000
Message-ID: <206286.rc1050269173@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1050269173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xenserver";
> +    repo = "xe-guest-utilities";
> +    rev = "v${version}";
> +    hash = "sha256-gMb8QIUg8t0SiTtUzqeh4XM5hHgCXuf5KlV3OeoU0LI=";
>    };
> -  buildInputs = [ bzip2 gnutar gnused python2 lzo zlib xz gnugrep which ];
> -  patches = [ ./ip-address.patch ];

Can we delete the patch file?
