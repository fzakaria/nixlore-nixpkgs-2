From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [py]qtwebengine: meta.platforms; use in qutebrowser, calibre
Date: Wed, 27 Apr 2022 00:58:11 +0000
Message-ID: <170196.rc859287602@nixpkgs.nixlore.dev>
In-Reply-To: <170196.patch.cf3d9c3cf1c4@nixpkgs.nixlore.dev>
References: <170196@nixpkgs.nixlore.dev> <170196.patch.cf3d9c3cf1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170196#discussion_r859287602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -240,7 +240,21 @@ qtModule {
>    meta = with lib; {
>      description = "A web engine based on the Chromium web browser";
>      maintainers = with maintainers; [ matthewbauer ];
> -    platforms = platforms.unix;
> +
> +    # qtwebengine-5.15.8: "QtWebEngine can only be built for x86, x86-64, ARM, Aarch64, and MIPSel architectures."

Split the comment in the classic 80-char limit.
