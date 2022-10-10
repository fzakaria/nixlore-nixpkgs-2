From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 10 Oct 2022 11:52:15 +0000
Message-ID: <188389.rc991200918@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.924f761fc59a@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.924f761fc59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r991200918
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/ppx.nix b/pkgs/development/ocaml-modules/irmin/ppx.nix
> @@ -1,21 +1,22 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/mirage/irmin/releases/download/${version}/irmin-${version}.tbz";
> -    sha256 = "10r7j4z4gx3dp48lavjhpb1cam27n6ch751amslb0drphy53l00n";
> +    sha256 = "sha256-kig2EWww7GgGijhpSgm7pSHPR+3Q5K5E4Ha5tJY9oYA=";
>    };
>  
> -  minimumOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.10";
```
