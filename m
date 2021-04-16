From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Fri, 16 Apr 2021 17:27:15 +0000
Message-ID: <111930.rc615012902@nixpkgs.nixlore.dev>
In-Reply-To: <111930.rc570322340@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev> <111930.rc570322340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#discussion_r615012902
X-GitHub-Login: 1000101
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

Ah, gosh, I feel stupid now. I didn't notice that I've left v2 here as well (it changed in the meantime but I didn't do a rebase). Sorry!!!
