From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 20:37:40 +0000
Message-ID: <130472.rc671741132@nixpkgs.nixlore.dev>
In-Reply-To: <130472.patch.e023025ee026@nixpkgs.nixlore.dev>
References: <130472@nixpkgs.nixlore.dev> <130472.patch.e023025ee026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130472#discussion_r671741132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/rhino/default.nix b/pkgs/development/libraries/java/rhino/default.nix
> @@ -1,23 +1,19 @@
> [...]
>      url = "mirror://mozilla/js/rhino1_7R2.zip";
>      sha256 = "1p32hkghi6bkc3cf2dcqyaw5cjj7403mykcp0fy8f5bsnv0pszv7";
>    };
>  
> +  xbeans  = fetchurl {
> +    url = "http://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
> +    sha256 = "1pb08d9j81d0wz5wj31idz198iwhqb7mch872n08jh1354rjlqwk";
> +  };

Can you move this back, too?
