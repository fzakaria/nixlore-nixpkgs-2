From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-lsp: 1.4.0 -> 1.4.1
Date: Wed, 17 Mar 2021 08:53:00 +0000
Message-ID: <116584.rc595820442@nixpkgs.nixlore.dev>
In-Reply-To: <116584.patch.b494710a9498@nixpkgs.nixlore.dev>
References: <116584@nixpkgs.nixlore.dev> <116584.patch.b494710a9498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116584#discussion_r595820442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
> @@ -73,6 +73,6 @@ buildDunePackage {
>      description = "OCaml Language Server Protocol implementation";
>      license = lib.licenses.isc;
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.symphorien ];
> +    maintainers = [ maintainers.symphorien maintainers.marsam ];

```suggestion
    maintainers = with maintainers; [ symphorien marsam ];
```
