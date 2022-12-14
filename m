From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: 6.103.3 -> 6.107.1
Date: Wed, 14 Dec 2022 19:15:40 +0000
Message-ID: <206095.rc1048869074@nixpkgs.nixlore.dev>
In-Reply-To: <206095.patch.3b73fe076c4f@nixpkgs.nixlore.dev>
References: <206095@nixpkgs.nixlore.dev> <206095.patch.3b73fe076c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206095#discussion_r1048869074
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lustre-v6/default.nix b/pkgs/development/ocaml-modules/lustre-v6/default.nix
> @@ -1,29 +1,30 @@
> [...]
>  buildDunePackage rec {
>    pname = "lustre-v6";
> -  version = "6.103.3";
> +  version = "6.107.1";
>  
>    useDune2 = true;
>  
>    minimalOCamlVersion = "4.05";

```suggestion
  minimalOCamlVersion = "4.12";

```
