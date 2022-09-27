From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: Use pre-vendored cargo dependencies
Date: Tue, 27 Sep 2022 18:30:48 +0000
Message-ID: <193093.rc981585304@nixpkgs.nixlore.dev>
In-Reply-To: <193093.rc981534049@nixpkgs.nixlore.dev>
References: <193093@nixpkgs.nixlore.dev> <193093.rc981534049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193093#discussion_r981585304
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -41,12 +34,15 @@ in stdenv.mkDerivation {
>      substituteInPlace ./make-linux.mk \
>        --replace '-march=armv6zk' "" \
>        --replace '-mcpu=arm1176jzf-s' ""
> +

Huh? I don't think there is an upstream issue here? I'm of the impression this is a packaging issue here and not an upstream issue. However, I can add some more details to clarify why it's needed.
