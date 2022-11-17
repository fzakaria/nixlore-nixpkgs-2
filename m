From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: init at unstable-2022-11-10
Date: Thu, 17 Nov 2022 12:55:22 +0000
Message-ID: <201613.rc1025153039@nixpkgs.nixlore.dev>
In-Reply-To: <201613.rc1025066251@nixpkgs.nixlore.dev>
References: <201613@nixpkgs.nixlore.dev> <201613.rc1025066251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201613#discussion_r1025153039
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asmjit/default.nix b/pkgs/development/libraries/asmjit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, lib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "asmjit";
> +  version = "0c03ed2";

The version of asmjit I found is [1.9.0](https://github.com/asmjit/asmjit/blob/0c03ed2f7497441ac0de232bda2e6b8cc041b2dc/src/asmjit/core/api-config.h#L16).
I have requested upstream to add the tag. (https://github.com/asmjit/asmjit/issues/390)
