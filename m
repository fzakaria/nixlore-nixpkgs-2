From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Mon, 25 Jul 2022 13:27:24 +0000
Message-ID: <181319.rc928883846@nixpkgs.nixlore.dev>
In-Reply-To: <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r928883846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
> +in stdenv.mkDerivation {
> +  pname = "ballerina";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
> +    inherit sha256;

```suggestion
in stdenv.mkDerivation {
  pname = "ballerina";
  inherit version;

  src = fetchzip {
    url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
    sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
```
