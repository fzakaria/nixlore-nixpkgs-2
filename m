From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: add aarch64-darwin support
Date: Sun, 16 Apr 2023 00:29:52 +0000
Message-ID: <203310.rc1167672073@nixpkgs.nixlore.dev>
In-Reply-To: <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
References: <203310@nixpkgs.nixlore.dev> <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203310#discussion_r1167672073
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -67,6 +67,35 @@
>  , mesa
>  , xkeyboard_config
>  , enableProprietaryCodecs ? true
> +  # darwin
> +, clang_14
> +, moveBuildTree

This can now be removed.
