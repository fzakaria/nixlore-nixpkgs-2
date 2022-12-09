From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modsecurity_standalone: 2.9.3 -> 2.9.6
Date: Fri, 09 Dec 2022 23:25:23 +0000
Message-ID: <204867.rc1044909538@nixpkgs.nixlore.dev>
In-Reply-To: <204867.rc1044901400@nixpkgs.nixlore.dev>
References: <204867@nixpkgs.nixlore.dev> <204867.rc1044901400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204867#discussion_r1044909538
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/modsecurity/default.nix b/pkgs/tools/security/modsecurity/default.nix
> @@ -37,7 +39,7 @@ stdenv.mkDerivation rec {
>    outputs = ["out" "nginx"];
>    # by default modsecurity's install script copies compiled output to httpd's modules folder
>    # this patch removes those lines
> -  patches = [ ./Makefile.in.patch ];
> +  patches = [ ./Makefile.am.patch ];

Thanks for that!
