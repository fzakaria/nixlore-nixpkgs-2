From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sun, 18 Jun 2023 12:50:42 +0000
Message-ID: <238378.rc1233276106@nixpkgs.nixlore.dev>
In-Reply-To: <238378@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1233276106
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/omorfi/hfst.nix b/pkgs/applications/misc/omorfi/hfst.nix
> @@ -0,0 +1,47 @@
> [...]
> +, libtool
> +, stdenv
> +, swig
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hfst";

Just in case: https://github.com/sikmir/nur-packages/blob/master/pkgs/linguistics/hfst/default.nix
