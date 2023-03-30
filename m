From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.reason-native.qcheck-rely: fix build
Date: Thu, 30 Mar 2023 07:15:38 +0000
Message-ID: <223793.rc1152829890@nixpkgs.nixlore.dev>
In-Reply-To: <223793.patch.132c838c529d@nixpkgs.nixlore.dev>
References: <223793@nixpkgs.nixlore.dev> <223793.patch.132c838c529d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223793#discussion_r1152829890
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix b/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
> @@ -6,7 +6,7 @@ buildDunePackage rec {
>  
>    src = ./.;
>  
> -  useDune2 = true;
> +  duneVersion = "2";

```suggestion
  duneVersion = "3";
```
