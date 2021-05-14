From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyfuse3: 3.1.1 -> 3.2.0
Date: Fri, 14 May 2021 16:37:49 +0000
Message-ID: <122954.rc632655940@nixpkgs.nixlore.dev>
In-Reply-To: <122954.patch.905f3041f56d@nixpkgs.nixlore.dev>
References: <122954@nixpkgs.nixlore.dev> <122954.patch.905f3041f56d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122954#discussion_r632655940
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
> @@ -36,7 +28,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python 3 bindings for libfuse 3 with async I/O support";
>      homepage = "https://github.com/libfuse/pyfuse3";
> -    license = licenses.gpl2;
> +    license = licenses.lgpl2Plus;

https://github.com/libfuse/pyfuse3/blob/66bcbec96d214a38a47d42539fcf1db90de0d228/LICENSE
