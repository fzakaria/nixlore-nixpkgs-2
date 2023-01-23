From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topkg: 1.0.3 -> 1.0.5
Date: Mon, 23 Jan 2023 23:51:46 +0000
Message-ID: <166450.rc1084687363@nixpkgs.nixlore.dev>
In-Reply-To: <166450.patch.0d70a4119b08@nixpkgs.nixlore.dev>
References: <166450@nixpkgs.nixlore.dev> <166450.patch.0d70a4119b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166450#discussion_r1084687363
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
> @@ -10,8 +10,8 @@ build system is required, the attribute `run` can be used.
>  let
>    param =
>    if lib.versionAtLeast ocaml.version "4.03" then {
> -    version = "1.0.3";
> -    sha256 = "0b77gsz9bqby8v77kfi4lans47x9p2lmzanzwins5r29maphb8y6";
> +    version = "1.0.5";
> +    sha256 = "sha256-RSCCYm5lGsSxYzwrSuTK16vrH7ahMEbmmfle7Fi10cc=";

```suggestion
    version = "1.0.3";
    sha256 = "0b77gsz9bqby8v77kfi4lans47x9p2lmzanzwins5r29maphb8y6";
  } else if lib.versionAtLeast ocaml.version "4.05" then {
    version = "1.0.5";
    sha256 = "sha256-RSCCYm5lGsSxYzwrSuTK16vrH7ahMEbmmfle7Fi10cc=";
```
