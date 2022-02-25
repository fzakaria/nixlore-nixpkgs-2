From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 25 Feb 2022 15:58:02 +0000
Message-ID: <160782.rc814887067@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc812098096@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc812098096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r814887067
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

> I should be different in each stable release. The CM_linux_packages.cmake used to create the .deb and .rpm packages uses it to determine the version. Should I add a comment with the link above?

Ah, that makes sense. A comment sounds good :+1:
