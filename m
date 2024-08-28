From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Wed, 28 Aug 2024 13:15:59 +0000
Message-ID: <245379.rc1734658299@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1711178755@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1711178755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1734658299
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

I am not sure, someone please decide 😓
