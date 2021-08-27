From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Fri, 27 Aug 2021 09:13:01 +0000
Message-ID: <134657.rc697283514@nixpkgs.nixlore.dev>
In-Reply-To: <134657.rc697277917@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.rc697277917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r697283514
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rfc7748/default.nix b/pkgs/development/ocaml-modules/rfc7748/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.03";
> +
> +  propagatedBuildInputs = [ zarith ];
> +
> +  doCheck = true;

That’s up to you, but indeed, this is a way to fix these issues.
