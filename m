From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Fri, 27 Aug 2021 09:06:58 +0000
Message-ID: <134657.rc697279460@nixpkgs.nixlore.dev>
In-Reply-To: <134657.rc697277917@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.rc697277917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r697279460
X-GitHub-Login: fufexan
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

Should I set `minimumOCamlVersion` to 4.05 and only `doCheck` if the ocaml version is > 4.06?
