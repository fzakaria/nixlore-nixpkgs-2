From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix fcitx5
Date: Sun, 17 Jan 2021 17:16:59 +0000
Message-ID: <109649.rc559210685@nixpkgs.nixlore.dev>
In-Reply-To: <109649.patch.a6123808ccfd@nixpkgs.nixlore.dev>
References: <109649@nixpkgs.nixlore.dev> <109649.patch.a6123808ccfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109649#discussion_r559210685
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -34,6 +41,7 @@ mkDerivation rec {
>      qtx11extras
>      libxcb
>      libXdmcp
> +    qtbase

This is probably not needed
