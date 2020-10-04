From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfshell: 0.8.1 -> unstable-2020-04-11
Date: Sun, 04 Oct 2020 02:35:29 +0000
Message-ID: <92531.rc499199170@nixpkgs.nixlore.dev>
In-Reply-To: <92531.rc495157622@nixpkgs.nixlore.dev>
References: <92531@nixpkgs.nixlore.dev> <92531.rc495157622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92531#discussion_r499199170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mpfshell/default.nix b/pkgs/development/tools/mpfshell/default.nix
> @@ -1,14 +1,14 @@
>  { lib, python3Packages, fetchFromGitHub }:
>  
>  python3Packages.buildPythonPackage rec {
> -  name = "mpfshell-${version}";
> -  version = "0.8.1";
> +  pname = "mpfshell-unstable";
> +  version = "2020-04-11";

I'm not sure that is still up to date since we've moved to `pname`.
