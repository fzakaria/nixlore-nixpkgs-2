From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microscheme: refactor, fix build on darwin and cross-compilation
Date: Wed, 17 Feb 2021 07:30:47 +0000
Message-ID: <113369.rc577380918@nixpkgs.nixlore.dev>
In-Reply-To: <113369.patch.f40849784af0@nixpkgs.nixlore.dev>
References: <113369@nixpkgs.nixlore.dev> <113369.patch.f40849784af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113369#discussion_r577380918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microscheme/default.nix b/pkgs/development/compilers/microscheme/default.nix
> @@ -1,21 +1,24 @@
> [...]
> -  src = fetchzip {
> -    name = "${pname}-${version}-src";
> -    url = "https://github.com/ryansuchocki/microscheme/archive/v${version}.tar.gz";
> -    sha256 = "1r3ng4pw1s9yy1h5rafra1rq19d3vmb5pzbpcz1913wz22qdd976";
> +  src = fetchFromGitHub {
> +    owner = "ryansuchocki";
> +    repo = "microscheme";
> +    rev = "b80901f4c7f42a372d51d92fe501263f6f54fd1a";

Does upstream not tag releases?
