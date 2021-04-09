From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 09 Apr 2021 19:44:53 +0000
Message-ID: <118921.rc610868153@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r610868153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      };
> +      outputHash = "sha256:15vndprms0vi5rbvf67hqxwgs3xhlcrxbzn4z3kz9d54g0z1zbzh";
> +      outputHashMode = "recursive";
> +      nativeBuildInputs = [ aria2 cacert ];
> +      meta = {
> +        license = lib.licenses.cc-by-sa-25;
> +        description = "Assets for the Unvanquished game";
> +      };

Those information will not be accessible from nix or search.nixos.org and are also incomplete. I suggest merging them with the final meta section.
