From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Thu, 31 Aug 2023 05:19:35 +0000
Message-ID: <247022.rc1311104895@nixpkgs.nixlore.dev>
In-Reply-To: <247022.patch.e525b6b75317@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev> <247022.patch.e525b6b75317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#discussion_r1311104895
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tls/async.nix b/pkgs/development/ocaml-modules/tls/async.nix
> @@ -8,6 +8,11 @@ buildDunePackage rec {
>    minimalOCamlVersion = "4.11";
>    duneVersion = "3";

```suggestion
  minimalOCamlVersion = "4.13";
```
