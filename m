From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:11:49 +0000
Message-ID: <126411.rc734714183@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.ae0def42e894@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.ae0def42e894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734714183
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -81,10 +81,6 @@ buildPythonPackage rec {
>      py.test ${pytestFlags} tests
>    '';
>  
> -  # IOKit's dependencies are inconsistent between OSX versions, so this is the best we
> -  # can do until nix 1.11's release
> -  __impureHostDeps = [ "/usr/lib" ];
> -

Woohoo!
