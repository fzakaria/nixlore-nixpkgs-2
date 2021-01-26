From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with VoIP support
Date: Tue, 26 Jan 2021 18:46:04 +0000
Message-ID: <110595.rc564747632@nixpkgs.nixlore.dev>
In-Reply-To: <110595.rc563201988@nixpkgs.nixlore.dev>
References: <110595@nixpkgs.nixlore.dev> <110595.rc563201988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595#discussion_r564747632
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -59,12 +73,18 @@ mkDerivation rec {
>      qtquickcontrols2
>      qtgraphicaleffects
>      qtkeychain
> -  ] ++ lib.optional stdenv.isDarwin qtmacextras;
> +  ] ++ lib.optional stdenv.isDarwin qtmacextras
> +    ++ lib.optionals voipSupport voipDeps;

All right...
