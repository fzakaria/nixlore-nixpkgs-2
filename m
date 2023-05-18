From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Thu, 18 May 2023 16:15:02 +0000
Message-ID: <230900.rc1198016612@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1188843818@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1188843818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198016612
X-GitHub-Login: SuperSandro2000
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

Whats the actual error? If it can't be solved within nix because they have the same version, you probably need to patch the cargo file.
