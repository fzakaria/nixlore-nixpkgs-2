From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh the Ocaml package examples; document `useDune2`
Date: Sun, 20 Jun 2021 17:00:45 +0000
Message-ID: <127520.rc654962297@nixpkgs.nixlore.dev>
In-Reply-To: <127520.patch.3529667a75d0@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev> <127520.patch.3529667a75d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520#discussion_r654962297
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
> @@ -4,60 +4,83 @@ OCaml libraries should be installed in `$(out)/lib/ocaml/${ocaml.version}/site-l
> [...]
>    pname = "wtf8";
> -  version = "1.0.1";
> +  version = "1.0.2";
> +
> +  useDune2 = true;
>  
> -  minimumOCamlVersion = "4.01";
> +  minimumOCamlVersion = "4.02";

```suggestion
  minimalOCamlVersion = "4.02";
```
