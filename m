From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 07 Jul 2022 14:15:36 +0000
Message-ID: <180436.rc915927460@nixpkgs.nixlore.dev>
In-Reply-To: <180436@nixpkgs.nixlore.dev>
References: <180436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180436#discussion_r915927460
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix b/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix
> @@ -0,0 +1,24 @@
> [...]
> +}:
> +
> +buildDunePackage {
> +  pname = "mimic-happy-eyeballs";
> +
> +  inherit (mimic) src version;
> +
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
