From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:58:04 +0000
Message-ID: <127003.rc652830506@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652830506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libs3/default.nix b/pkgs/development/libraries/libs3/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchFromGitHub, curl, libxml2 }:
>  
>  stdenv.mkDerivation {
> -  name = "libs3-2018-12-03";
> +  pname = "libs3";
> +  version = "2018-12-03";

```suggestion
  version = "unstable-2018-12-03";
```
