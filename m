From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_why3:_1.5.1_=E2=86=92_1.6.0;_ocamlPackages.lamb?= =?utf-8?q?dapi:_2.2.1_=E2=86=92_2.3.1?=
Date: Thu, 16 Mar 2023 06:48:42 +0000
Message-ID: <220986.rc1138194548@nixpkgs.nixlore.dev>
In-Reply-To: <220986.patch.eb5dd9c7b682@nixpkgs.nixlore.dev>
References: <220986@nixpkgs.nixlore.dev> <220986.patch.eb5dd9c7b682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220986#discussion_r1138194548
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lambdapi/default.nix b/pkgs/development/ocaml-modules/lambdapi/default.nix
> @@ -17,15 +17,14 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "Deducteam";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-p2ZjSfiZwkf8X4fSNJx7bAVpTFl4UBHIEANIWF7NGCs=";
> +  src = fetchurl {
> +    url = "https://github.com/Deducteam/lambdapi/releases/download/${version}/lambdapi-${version}.tbz";
> +    hash = "sha256-xWnKJtfTaLBNxpq4+LNLvVyqLg5wP7yD4FTvm0853XU=";

```suggestion
    hash = "sha256-7ww2TjVcbEQyfmLnnEhLGAjW4US9a4mdOfDJw6NR1fI=";
```
