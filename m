From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: 1.2.1 -> 1.4.1 [WIP]
Date: Tue, 27 Apr 2021 12:53:33 +0000
Message-ID: <120757.rc621179065@nixpkgs.nixlore.dev>
In-Reply-To: <120757.patch.60c8313384fd@nixpkgs.nixlore.dev>
References: <120757@nixpkgs.nixlore.dev> <120757.patch.60c8313384fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120757#discussion_r621179065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jugglinglab/default.nix b/pkgs/tools/misc/jugglinglab/default.nix
> @@ -1,12 +1,12 @@
>  { lib, stdenv, fetchFromGitHub, jre, makeWrapper, ant, jdk }:
>  stdenv.mkDerivation rec {
> -  version = "1.2.1";
> -  name = "jugglinglab";
> +  version = "1.4.1";
> +  pname = "jugglinglab";
>    src = fetchFromGitHub {

```suggestion
  pname = "jugglinglab";
  version = "1.4.1";
  
  src = fetchFromGitHub {
```
