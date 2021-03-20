From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 20:24:00 +0000
Message-ID: <116953.rc598155663@nixpkgs.nixlore.dev>
In-Reply-To: <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598155663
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

I'd keep it simple as it was.
Yes, some code was duplicated, but it did not require additional comment (with extraMentalLoad to a code reader)
