From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: Use pre-vendored cargo dependencies
Date: Tue, 27 Sep 2022 20:40:19 +0000
Message-ID: <193093.rc981693052@nixpkgs.nixlore.dev>
In-Reply-To: <193093.rc981534049@nixpkgs.nixlore.dev>
References: <193093@nixpkgs.nixlore.dev> <193093.rc981534049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193093#discussion_r981693052
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -41,12 +34,15 @@ in stdenv.mkDerivation {
>      substituteInPlace ./make-linux.mk \
>        --replace '-march=armv6zk' "" \
>        --replace '-mcpu=arm1176jzf-s' ""
> +

thanks, it will help with the next release
