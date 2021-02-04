From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Thu, 04 Feb 2021 15:37:05 +0000
Message-ID: <111930.rc570322340@nixpkgs.nixlore.dev>
In-Reply-To: <111930.patch.e1980bb87635@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev> <111930.patch.e1980bb87635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#discussion_r570322340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-codegen/default.nix b/pkgs/tools/networking/swagger-codegen/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
> -    url = "https://repo1.maven.org/maven2/io/swagger/${pname}-cli/${version}/${jarfilename}";
> -    sha256 = "06xx42ayh4xqpr71lq1hj7kv1v6m9ld9jm1d15fhs935zqckv32a";
> +    url = "https://repo1.maven.org/maven2/io/swagger/codegen/v3/${pname}-cli/${version}/${jarfilename}";
> +    sha256 = "0akkc0mdxp2mhn8dl3lwv6y11b718aza78cndn9p7736ffw5q6s0";
>    };
>  
>    phases = [ "installPhase" ];

Please do not overwrite phases and instead the one that should no run.
