From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kreative-square-fonts: init at unstable-2021-01-29
Date: Wed, 31 Mar 2021 19:20:45 +0000
Message-ID: <111238.rc605159458@nixpkgs.nixlore.dev>
In-Reply-To: <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev> <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238#discussion_r605159458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  pname = "kreative-square-fonts";

```suggestion
let
  pname = "kreative-square-fonts";
  version = "unstable-2021-01-29";
fetchFromGitHub {
  name = "${pname}-${version}";
```
