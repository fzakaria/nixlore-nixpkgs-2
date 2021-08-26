From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ocaml print intf
Date: Thu, 26 Aug 2021 13:04:04 +0000
Message-ID: <134110.rc696608330@nixpkgs.nixlore.dev>
In-Reply-To: <134110.patch.0e0710c429b6@nixpkgs.nixlore.dev>
References: <134110@nixpkgs.nixlore.dev> <134110.patch.0e0710c429b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134110#discussion_r696608330
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix b/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "0hw4gl7irarcywibdjqxmrga8f7yj52wgy7sc7n0wyy74jzxb8np";
> +  };
> +
> +  buildInputs = [ dune-build-info bos ];
> +
> +  meta = with lib; {
> +    description = "Pretty print an OCaml cmi/cmt/cmti file in human-readable OCaml signature form ";
> +    homepakge = "https://github.com/${author}/${pname}";

```suggestion
    homepage = "https://github.com/${author}/${pname}";
```
