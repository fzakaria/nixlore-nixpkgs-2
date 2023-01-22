From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ocp-indent Homepage
Date: Sun, 22 Jan 2023 14:18:15 +0000
Message-ID: <207901.rc1083462810@nixpkgs.nixlore.dev>
In-Reply-To: <207901.patch.676f8330f8de@nixpkgs.nixlore.dev>
References: <207901@nixpkgs.nixlore.dev> <207901.patch.676f8330f8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207901#discussion_r1083462810
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocp-indent/default.nix b/pkgs/development/tools/ocaml/ocp-indent/default.nix
> @@ -18,7 +18,7 @@ buildDunePackage rec {
>    buildInputs = [ cmdliner ];
>  
>    meta = with lib; {
> -    homepage = "http://typerex.ocamlpro.com/ocp-indent.html";
> +    homepage = "https://github.com/OCamlPro/ocp-indent";

```suggestion
    homepage = "https://www.typerex.org/ocp-indent.html";
```
