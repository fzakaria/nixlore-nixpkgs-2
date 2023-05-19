From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Fri, 19 May 2023 05:58:09 +0000
Message-ID: <230900.rc1198574726@nixpkgs.nixlore.dev>
In-Reply-To: <230900.rc1188843818@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.rc1188843818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198574726
X-GitHub-Login: MGlolenstine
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

I realised that `v1.2.1` has been released, and while some dependencies do change, the source still doesn't want to build due to the above error.
(Updating it to `v1.2.1`)
