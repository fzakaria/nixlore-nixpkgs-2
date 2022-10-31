From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Mon, 31 Oct 2022 00:43:26 +0000
Message-ID: <191966.rc1008957245@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.fa28ed48582c@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.fa28ed48582c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1008957245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
> @@ -2,16 +2,28 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "isabelle-linter";
> -  version = "Isabelle2021-1-v1.0.0";
> +  version = "2022-09-05";

```suggestion
  version = "unstable-2022-09-05";
```
