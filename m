From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Wed, 02 Mar 2022 22:10:02 +0000
Message-ID: <162093.rc818145319@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc816785027@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc816785027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r818145319
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -69,14 +76,28 @@ stdenv.mkDerivation rec {
>    postInstall = optionalString enablePython ''
>      mkdir -p $python/${python.sitePackages}
>      mv $out/${python.sitePackages}/* $python/${python.sitePackages}
> +    rm -rf $out/lib

Done
