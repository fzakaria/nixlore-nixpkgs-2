From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 20:29:21 +0000
Message-ID: <116953.rc598156254@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598155663@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598155663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598156254
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,14 +1,38 @@
> [...]
> +    ])
> +    else with ocaml-ng.ocamlPackages_4_05; [
> +      ocaml
> +      camlp4
> +    ];
> +
> +  # extraPatch gets appended to the default prePatch. If prePatch is given,
> +  # it overrides the default prePatch and extraPatch is irrelevant

I mean in the original code and here https://github.com/NixOS/nixpkgs/issues/95638#issuecomment-776875554

Also, Haxe 4 is not yet well tested on NixOS and may require more patches.
