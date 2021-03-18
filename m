From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages_4_{11,12}: merlin: 3.4.2 -> 4.1; dot-merlin-reader: 3.4.2 -> 4.1
Date: Thu, 18 Mar 2021 21:04:12 +0000
Message-ID: <116756.rc597241064@nixpkgs.nixlore.dev>
In-Reply-To: <116756.patch.9276e328d4be@nixpkgs.nixlore.dev>
References: <116756@nixpkgs.nixlore.dev> <116756.patch.9276e328d4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116756#discussion_r597241064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
> @@ -0,0 +1,77 @@
> [...]
> +    menhir
> +  ];
> +
> +  meta = with lib; {
> +    description = "An editor-independent tool to ease the development of programs in OCaml";
> +    homepage = "https://github.com/ocaml/merlin";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.vbgl maintainers.sternenseemann ];

```suggestion
    maintainers = with maintainers; [ vbgl sternenseemann ];
```
