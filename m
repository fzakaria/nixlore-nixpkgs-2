From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 20 Sep 2021 22:52:37 +0000
Message-ID: <137939.rc712567594@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc712001658@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc712001658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r712567594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -1,27 +1,50 @@
> [...]
> +, openssl
> +, libpcap
> +, python3
> +, curl
> +, Security
> +, CoreFoundation
> +, cctools
> +, lzma ? null

This means there is something wrong here. lzma is an alias to xz. Either replace lzma with xz or remove it entirely if xz is already part of the inputs/buildInputs.
