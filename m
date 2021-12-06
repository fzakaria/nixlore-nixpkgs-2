From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-*: update
Date: Mon, 06 Dec 2021 03:38:00 +0000
Message-ID: <148803.rc762682625@nixpkgs.nixlore.dev>
In-Reply-To: <148803.patch.192e4796d9d6@nixpkgs.nixlore.dev>
References: <148803@nixpkgs.nixlore.dev> <148803.patch.192e4796d9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148803#discussion_r762682625
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -53,7 +53,7 @@ mkDerivation rec {
>  
>    prePatch = ''
>      ln -s ${pyStroke} modules/pinyinhelper/$(stripHash ${pyStroke})
> -    ln -s ${pyTable} modules/pinyinhelper/$(stripHash ${pyTable})
> +    ln -s ${pyTable}  modules/pinyinhelper/$(stripHash ${pyTable})

Why add a space?
