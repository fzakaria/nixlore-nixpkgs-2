From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.slug: init at 1.0.1
Date: Tue, 18 Apr 2023 11:14:13 +0000
Message-ID: <226669.rc1169876562@nixpkgs.nixlore.dev>
In-Reply-To: <226669.rc1169548858@nixpkgs.nixlore.dev>
References: <226669@nixpkgs.nixlore.dev> <226669.rc1169548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226669#discussion_r1169876562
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

Fixed by force pushing [114ea42](https://github.com/NixOS/nixpkgs/pull/226669/commits/114ea420db12a3a6fa19b6aadce52b25819c3481).
