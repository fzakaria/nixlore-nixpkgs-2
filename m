From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edir: 2.16 -> 2.22
Date: Fri, 29 Sep 2023 14:02:36 +0000
Message-ID: <257933.rc1341407726@nixpkgs.nixlore.dev>
In-Reply-To: <257933.rc1341349150@nixpkgs.nixlore.dev>
References: <257933@nixpkgs.nixlore.dev> <257933.rc1341349150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257933#discussion_r1341407726
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edir/default.nix b/pkgs/tools/misc/edir/default.nix
> @@ -2,13 +2,23 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "ro1GZkJ6xDZcMRaWTAW/a2qhFbZAxsduvGO3C4sOI+A=";
> +    sha256 = "sha256-Z4p16v0J7mgl1Av8tdUZ6vSILgbOpLHs3rWx2P7AH+E=";
>    };
>  
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools

Thank you, you're right. I removed it.
