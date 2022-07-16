From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Sat, 16 Jul 2022 19:00:43 +0000
Message-ID: <180865.rc922710807@nixpkgs.nixlore.dev>
In-Reply-To: <180865.rc922588682@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.rc922588682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r922710807
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "boron";
> +  version = "2.0.8";
> +
> +  src = fetchgit {

done in https://github.com/NixOS/nixpkgs/pull/180865/commits/a8b27f7fd36d24d79913bf8c08933829ee426e29
