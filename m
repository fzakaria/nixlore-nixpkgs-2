From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.slug: init at 1.0.1
Date: Tue, 18 Apr 2023 11:08:52 +0000
Message-ID: <226669.rc1169871012@nixpkgs.nixlore.dev>
In-Reply-To: <226669.rc1169548858@nixpkgs.nixlore.dev>
References: <226669@nixpkgs.nixlore.dev> <226669.rc1169548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226669#discussion_r1169871012
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/slug/default.nix b/pkgs/development/ocaml-modules/slug/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "ocaml-slug";
> +    rev = version;
> +    sha256 = "sha256-pIk/0asSyibXbwmBSBuLwl2SS9aw6dNDDvwO+1VJGf8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    re
> +    uutf

You seem to be right! I don't understand; I didn't take it from the `.opam` file but I added it after some tests. What in the world did I do? :thinking:
