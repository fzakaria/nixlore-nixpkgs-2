From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: add release note for 3.x
Date: Mon, 26 Apr 2021 00:15:09 +0000
Message-ID: <120569.rc619904347@nixpkgs.nixlore.dev>
In-Reply-To: <120569@nixpkgs.nixlore.dev>
References: <120569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120569#discussion_r619904347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,17 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, git, gnupg }:
> +{ lib, stdenv, fetchFromGitHub, git, gnupg, installShellFiles }:
>  
> -let version = "2.5.0"; in
> +let version = "3.1.0"; in
>  stdenv.mkDerivation {
>    pname = "yadm";
>    inherit version;

```suggestion
stdenv.mkDerivation rec {
  pname = "yadm";
  version = "3.1.0";
```
