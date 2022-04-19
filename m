From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 15:02:56 +0000
Message-ID: <169296.rc853183868@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853183868
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.3/default.nix b/pkgs/development/libraries/qt-6/6.3/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +        qtsvg
> +        qttools
> +        qttranslations
> +        qtvirtualkeyboard
> +        qtwebchannel
> +        # qtwebengine
> +        qtwebsockets
> +        # qtwebview

add comment? TODO fix build of qt6.qtwebengine
