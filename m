From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.0.4 -> 5.0.5
Date: Sat, 20 Mar 2021 15:36:43 +0000
Message-ID: <115386.rc598125465@nixpkgs.nixlore.dev>
In-Reply-To: <115386.patch.725701062448@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev> <115386.patch.725701062448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386#discussion_r598125465
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -48,6 +48,7 @@ mkDerivation rec {
>      homepage = "https://github.com/fcitx/fcitx5-qt";
>      license = with licenses; [ lgpl21Plus bsd3 ];
>      maintainers = with maintainers; [ poscat ];
> +    broken = lib.versionOlder qtbase.version "5.13";

It is fixable for qt 5.12. Check these patches.
https://github.com/NixOS/nixpkgs/pull/116748/files#diff-ea7a3a933b8f107b11a9c18c604e990761e6c6f590170d5420eb28838c30adc1R25
