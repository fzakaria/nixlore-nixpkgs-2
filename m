From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.routes:_1.0.0_=E2=86=92_2.0.0?=
Date: Wed, 15 Mar 2023 13:31:31 +0000
Message-ID: <221268.rc1137075533@nixpkgs.nixlore.dev>
In-Reply-To: <221268.rc1136617618@nixpkgs.nixlore.dev>
References: <221268@nixpkgs.nixlore.dev> <221268.rc1136617618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221268#discussion_r1137075533
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/routes/default.nix b/pkgs/development/ocaml-modules/routes/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  buildDunePackage rec {
>    pname = "routes";
> -  version = "1.0.0";
> +  version = "2.0.0";
>  
> -  useDune2 = true;
> +  duneVersion = "3";
>    minimalOCamlVersion = "4.05";

I guess this actually builds on older OCamls, so I guess it's fine. I'm going to reach out to @anuragsoni and see why it claims to have dropped support.
