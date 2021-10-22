From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: init at 0.26
Date: Fri, 22 Oct 2021 08:49:20 +0000
Message-ID: <141471.rc734354443@nixpkgs.nixlore.dev>
In-Reply-To: <141471.rc730937167@nixpkgs.nixlore.dev>
References: <141471@nixpkgs.nixlore.dev> <141471.rc730937167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141471#discussion_r734354443
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    data-encoding
> +    bisect_ppx
> +    cmdliner
> +  ];
> +
> +  checkInputs = [
> +    cacert
> +    coq.ocamlPackages.ca-certs

It's in checkInputs for `ca-certs` for some reason
