From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Fri, 16 Apr 2021 01:00:32 +0000
Message-ID: <119577.rc614487870@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r614487870
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

In this case is it correct to have `perl` as a propagated build input in `lxqt-build-tools`? With that it is not needed to add `perl` as an explicit dependence in `obconf-qt`, which successfully builds.
