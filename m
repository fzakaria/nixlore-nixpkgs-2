From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 07 Jul 2022 14:30:37 +0000
Message-ID: <180436.rc915944696@nixpkgs.nixlore.dev>
In-Reply-To: <180436@nixpkgs.nixlore.dev>
References: <180436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180436#discussion_r915944696
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/unix.nix b/pkgs/development/ocaml-modules/git/unix.nix
> @@ -1,32 +1,31 @@
> [...]
>  , ptime, mimic, ca-certs-nss, tls, tls-mirage
> -, cacert
> +, cacert, happy-eyeballs-lwt, git-mirage
>  }:
>  
>  buildDunePackage {
>    pname = "git-unix";
>    inherit (git) version src minimumOCamlVersion;

```suggestion
  inherit (git) version src minimalOCamlVersion;
```
