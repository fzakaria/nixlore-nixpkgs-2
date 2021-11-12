From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.phylogenetics: unstable-2020-11-23 -> 0.0.0
Date: Fri, 12 Nov 2021 13:05:00 +0000
Message-ID: <145553.rc748271231@nixpkgs.nixlore.dev>
In-Reply-To: <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
References: <145553@nixpkgs.nixlore.dev> <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145553#discussion_r748271231
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +    printbox
> +  ];
>  
> -  doCheck = false;  # many tests require bppsuite
> +  doCheck = true;
>  
>    meta = with lib; {
>      inherit (src.meta) homepage;

Don’t forget to fix the `meta.homepage` when switching to `fetchurl`.
