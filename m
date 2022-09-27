From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: Use pre-vendored cargo dependencies
Date: Tue, 27 Sep 2022 17:37:33 +0000
Message-ID: <193093.rc981534049@nixpkgs.nixlore.dev>
In-Reply-To: <193093.patch.93c49cb57095@nixpkgs.nixlore.dev>
References: <193093@nixpkgs.nixlore.dev> <193093.patch.93c49cb57095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193093#discussion_r981534049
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

can you add a comment that links back to more context, like the upstream issue? All the rest looks good.
