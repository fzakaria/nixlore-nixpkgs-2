From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonModules.polars: mark as broken
Date: Mon, 18 Jul 2022 11:33:43 +0000
Message-ID: <181878.rc923261219@nixpkgs.nixlore.dev>
In-Reply-To: <181878.rc922890836@nixpkgs.nixlore.dev>
References: <181878@nixpkgs.nixlore.dev> <181878.rc922890836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181878#discussion_r923261219
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -49,7 +49,33 @@ buildPythonPackage {
>    # ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    # Compiling arrow2 v0.10.1 (https://github.com/ritchie46/arrow2?branch=polars#da703ae3)

I've amended the comment to include information about what's needed to get to the error.
Thank you for catching that and let me know if you still think it needs more polish!
