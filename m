From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rye: unstable-2023-04-23 -> 0.6.0
Date: Sun, 04 Jun 2023 08:10:39 +0000
Message-ID: <235615.rc1216373399@nixpkgs.nixlore.dev>
In-Reply-To: <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev> <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615#discussion_r1216373399
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -9,24 +11,40 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "rye";
> -  version = "unstable-2023-04-23";
> +  version = "0.5.0";

```suggestion
  version = "0.6.0";
```
