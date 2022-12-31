From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roc-toolkit: add sox support
Date: Sat, 31 Dec 2022 09:05:00 +0000
Message-ID: <156892.rc1059614118@nixpkgs.nixlore.dev>
In-Reply-To: <156892.rc1059606811@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev> <156892.rc1059606811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892#discussion_r1059614118
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -37,15 +39,16 @@ stdenv.mkDerivation rec {
>      libunwind
>      openfec
>      libpulseaudio
> +    sox
>    ];

That's why I didn't merge this when I last looked at it, but was going to add it when it was brought up again a few days ago.

Anyways, I don't think it's worth breaking compatibility for options that don't really affect us at all, providing more customization is always good.

I'll push that change as soon as I can and land this.
