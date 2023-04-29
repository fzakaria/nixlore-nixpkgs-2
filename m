From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Sat, 29 Apr 2023 23:46:00 +0000
Message-ID: <218014.rc1181141753@nixpkgs.nixlore.dev>
In-Reply-To: <218014.patch.0edaaae3ffd1@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev> <218014.patch.0edaaae3ffd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#discussion_r1181141753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -87,83 +94,93 @@ buildPythonPackage rec {
> [...]
>  
>    propagatedBuildInputs = [
> -    cypari2
> -    jinja2
> -    numpy
> -    pkgconfig
> -    boost
> +    # native dependencies

This has nothing to do with cross compilation, right? If so maybe propagatedNativeBuildInputs is a better fit?
