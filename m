From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 15 Jun 2021 18:55:55 +0000
Message-ID: <125427.rc652069002@nixpkgs.nixlore.dev>
In-Reply-To: <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r652069002
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +            downloadPage = "https://github.com/reasonml/reason-native";
> +            homepage = "https://reason-native.com/";
> +            license = licenses.mit;
> +            maintainers = with maintainers; [ superherointj ];
> +          } // (prepkg.meta or {});
> +        } // prepkg)
> +  );
> +  cli = generic ./cli.nix; # Used only by Rely.

Why isn’t `cli` exported (i.e., within the scope)?
