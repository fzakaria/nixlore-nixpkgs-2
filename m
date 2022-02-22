From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 22 Feb 2022 15:56:21 +0000
Message-ID: <160782.rc812098096@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r812098096
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchgit
> +, cmake
> +, libjpeg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libyuv";
> +  version = "1787";

Does this version change upon every git commit to the stable branch? If not, i think using the `unstable-<date>` format is prefered.

If it does, a link to where the version can be found would be nice i think
