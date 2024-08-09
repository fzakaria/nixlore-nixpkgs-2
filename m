From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Fri, 09 Aug 2024 09:57:32 +0000
Message-ID: <245379.rc1711178755@nixpkgs.nixlore.dev>
In-Reply-To: <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1711178755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -5,6 +5,9 @@
>    qtbase,
>    qtdeclarative,
>    substituteAll,
> +  # clang-based c++ parser for qdoc and lupdate
> +  withClang ? false,

Hmm, I am not so super happy with this option name. Maybe we should name it instead withQDoc or withTools or withExtraTools? That it required clang is some detail which isn't really exposing what we want to do.
