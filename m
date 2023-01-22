From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 04:28:26 +0000
Message-ID: <212039.rc1083389066@nixpkgs.nixlore.dev>
In-Reply-To: <212039.rc1083387008@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev> <212039.rc1083387008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#discussion_r1083389066
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36819,7 +36819,7 @@ with pkgs;
>      wxGTK = wxGTK32;
>    };
>  
> -  megam = callPackage ../applications/science/misc/megam { };
> +  inherit (ocamlPackages) megam;

I think the reference in ocaml-packages.nix should be removed, however. The reason is https://github.com/NixOS/nixpkgs/pull/194417#issuecomment-1267182359.
