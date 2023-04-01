From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 06:27:43 +0000
Message-ID: <224042.rc1155065916@nixpkgs.nixlore.dev>
In-Reply-To: <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev> <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155065916
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix
> @@ -6,6 +6,9 @@
>  , gettext
>  , fcitx5
>  , librime
> +, rime-data
> +, symlinkJoin
> +, rimeData ? [ rime-data ]

Suggest a better name like `rimeDataPkgs` to avoid confusion.
