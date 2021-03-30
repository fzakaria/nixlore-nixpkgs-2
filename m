From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pyre: remove"
Date: Tue, 30 Mar 2021 07:48:03 +0000
Message-ID: <118014.rc603861217@nixpkgs.nixlore.dev>
In-Reply-To: <118014.patch.1f6e8c6a72d3@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev> <118014.patch.1f6e8c6a72d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014#discussion_r603861217
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10462,6 +10462,8 @@ in
>      ocamlPackages = ocaml-ng.ocamlPackages_4_07;
>    };
>  
> +  pyre = callPackage ../development/tools/pyre { };

This looks like an odd place to insert it back in.
