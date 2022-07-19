From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Tue, 19 Jul 2022 05:43:01 +0000
Message-ID: <181319.rc924079693@nixpkgs.nixlore.dev>
In-Reply-To: <181319.rc922225235@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.rc922225235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r924079693
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
> +in stdenv.mkDerivation {
> +  pname = "ballerina";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url =
> +      "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";

Applied.
