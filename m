From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.alcotest-mirage: init at 1.2.3
Date: Wed, 30 Jun 2021 03:03:13 +0000
Message-ID: <128601.rc661095850@nixpkgs.nixlore.dev>
In-Reply-To: <128601.patch.890bd256a5fb@nixpkgs.nixlore.dev>
References: <128601@nixpkgs.nixlore.dev> <128601.patch.890bd256a5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128601#discussion_r661095850
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcotest/mirage.nix b/pkgs/development/ocaml-modules/alcotest/mirage.nix
> @@ -0,0 +1,16 @@
> +{ lib, buildDunePackage, alcotest, lwt, logs, mirage-clock, duration }:
> +
> +buildDunePackage {
> +  pname = "alcotest-mirage";
> +
> +  inherit (alcotest) version src;

```suggestion
  inherit (alcotest) version src useDune2;
```
