From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klingon-piqad-hasta: Init at 203
Date: Sat, 03 Dec 2022 07:15:27 +0000
Message-ID: <151390.rc1038742568@nixpkgs.nixlore.dev>
In-Reply-To: <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev> <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390#discussion_r1038742568
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/klingon-piqad-hasta/default.nix b/pkgs/data/fonts/klingon-piqad-hasta/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchzip }:
> +
> +let
> +  pname = "klingon-piqad-hasta";
> +  version = "203";
> +in (fetchzip {
> +  name = "${pname}-${version}";

nit: you can use `pname`+`version` directly:
```suggestion
(fetchzip {
  pname = "klingon-piqad-hasta";
  version = "203";
```
