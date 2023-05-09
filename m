From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Tue, 09 May 2023 16:18:28 +0000
Message-ID: <230900.rc1188843818@nixpkgs.nixlore.dev>
In-Reply-To: <230900@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1188843818
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon_spin/default.nix b/pkgs/development/tools/fermyon_spin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, stdenv
> +, fetchzip
> +, autoPatchelfHook
> +, zlib
> +, gcc-unwrapped
> +}:
> +
> +stdenv.mkDerivation rec {

Since https://github.com/fermyon/spin/commit/445906dde996e3d6e91439d80a22645b78c51c20 we should be able to build from source in nix rather than relying on binary releases - IIRC I had a WIP branch somewhere but hadn't quite figured out how to make vergen happy
