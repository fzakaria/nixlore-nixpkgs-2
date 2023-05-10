From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.5 -> 0.7
Date: Wed, 10 May 2023 07:47:58 +0000
Message-ID: <230885.rc1189491151@nixpkgs.nixlore.dev>
In-Reply-To: <230885.rc1188788321@nixpkgs.nixlore.dev>
References: <230885@nixpkgs.nixlore.dev> <230885.rc1188788321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230885#discussion_r1189491151
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -1,31 +1,54 @@
> [...]
>      rev = version;
>      sha256 = "13mqif9b9iajpkrl9ijspdnvy82kxhprxd5mw3njk68rcn4z2pcm";
>    };
>  
> -  nativeBuildInputs = [ intltool ];
> -  buildInputs = [ gtk3 gobject-introspection ];
> -  propagatedBuildInputs =  with python3.pkgs; [ stem distutils_extra pygobject3 ];
> +  format = "other";

The problem was pointed out on the upstream too. https://gitlab.tails.boum.org/tails/onioncircuits/-/merge_requests/4
Fixed with the patch.
