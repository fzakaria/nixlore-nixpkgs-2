From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:55:14 +0000
Message-ID: <160782.rc810388266@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810388266
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchgit
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libyuv";
> +
> +  version = "1787";

Same as my comment above
