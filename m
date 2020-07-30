From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: 2.1.0 -> 2.2.1
Date: Thu, 30 Jul 2020 07:40:03 +0000
Message-ID: <94219.rc462808403@nixpkgs.nixlore.dev>
In-Reply-To: <94219.patch.d882893895a2@nixpkgs.nixlore.dev>
References: <94219@nixpkgs.nixlore.dev> <94219.patch.d882893895a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94219#discussion_r462808403
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/hisat2/default.nix b/pkgs/applications/science/biology/hisat2/default.nix
> @@ -1,16 +1,16 @@
> [...]
> +{stdenv, fetchurl, unzip, which, python3, perl}:
>  
>  stdenv.mkDerivation rec {
>    pname = "hisat2";
> -  version = "2.1.0";
> +  version = "2.2.1";
>  
>    src = fetchurl {

Use `fetchFromGitHub` instead.
