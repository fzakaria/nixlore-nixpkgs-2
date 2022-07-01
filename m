From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Fri, 01 Jul 2022 10:34:22 +0000
Message-ID: <178813.rc911843278@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc911463626@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc911463626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911843278
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  linux = stdenv.mkDerivation {
> +    inherit pname version src;
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    installPhase = ''
> +      cp -r . $out

@azahi see example like intellij-idea which. It is quite standalone tool.
