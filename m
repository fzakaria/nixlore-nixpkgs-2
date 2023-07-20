From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace -DCMAKE_BUILD_TYPE in cmakeFlags with cmakeBuildType
Date: Thu, 20 Jul 2023 15:44:05 +0000
Message-ID: <244391.rc1269655132@nixpkgs.nixlore.dev>
In-Reply-To: <244391.patch.1888b65bae0c@nixpkgs.nixlore.dev>
References: <244391@nixpkgs.nixlore.dev> <244391.patch.1888b65bae0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244391#discussion_r1269655132
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise-plugin/default.nix b/pkgs/development/libraries/rnnoise-plugin/default.nix
> @@ -33,23 +33,20 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals stdenv.isLinux [
> +    webkitgtk
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    WebKit
> +    MetalKit
> +    CoreAudioKit
> +    simd
> +  ];

Unrelated (whitespace?) change.
