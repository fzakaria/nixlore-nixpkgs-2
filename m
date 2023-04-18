From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 18 Apr 2023 20:57:18 +0000
Message-ID: <226734.rc1170562501@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1170562501
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -49,11 +45,76 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "sha256-Lmco0s9gIm9sIw7lCr5Iewye3RmrHEE4HLfyzRkQCm0=";
> +  };
> +
> +  gtest = fetchFromGitHub {
> +    owner = "google";
> +    repo = "googletest";
> +    rev = "v1.13.0";
> +    hash = "sha256-6LG2Q9QSQBG6oynBkgdtXBsUra6LXPOZWR6i0dPMdeY=";

Hash mismatch on ofborg.
