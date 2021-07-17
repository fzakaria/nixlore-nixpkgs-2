From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: 11.7.3 -> 12.3.0
Date: Sat, 17 Jul 2021 20:36:07 +0000
Message-ID: <130175.rc671740965@nixpkgs.nixlore.dev>
In-Reply-To: <130175.patch.6038ee544a25@nixpkgs.nixlore.dev>
References: <130175@nixpkgs.nixlore.dev> <130175.patch.6038ee544a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130175#discussion_r671740965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -30,14 +30,14 @@ let
>  in
>  buildPythonApplication rec {
>    pname = "ocrmypdf";
> -  version = "11.7.3";
> +  version = "12.3.0";
>    disabled = ! python3Packages.isPy3k;

```suggestion
```
this line is useless. python3Packages is always python3.
