From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2022 -> 2023
Date: Mon, 23 Oct 2023 23:04:05 +0000
Message-ID: <243497.rc1369357904@nixpkgs.nixlore.dev>
In-Reply-To: <243497.patch.3e9029366937@nixpkgs.nixlore.dev>
References: <243497@nixpkgs.nixlore.dev> <243497.patch.3e9029366937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243497#discussion_r1369357904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "isabelle-linter";
> -  version = "1.2.1";
> +  version = "Isabelle${isabelle.version}-v1.0.0";

This doesn't conform with the contributing guide.

I am no sure what upstream is doing but it is weird.

I would suggest the following:

```suggestion
  version = "2023-1.0.0";
```
