From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asleap: init at 06-20-2021
Date: Thu, 02 Jun 2022 19:36:33 +0000
Message-ID: <175969.rc888349632@nixpkgs.nixlore.dev>
In-Reply-To: <175969.rc888333776@nixpkgs.nixlore.dev>
References: <175969@nixpkgs.nixlore.dev> <175969.rc888333776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175969#discussion_r888349632
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
> @@ -0,0 +1,28 @@
> +{lib, stdenv, fetchFromGitHub, openssl, libpcap, libxcrypt}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "asleap";
> +  version = "06-20-2021";

Fixed.
