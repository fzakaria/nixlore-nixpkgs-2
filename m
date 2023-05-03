From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Wed, 03 May 2023 22:45:52 +0000
Message-ID: <227301.c1533846603@nixpkgs.nixlore.dev>
In-Reply-To: <227301@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#issuecomment-1533846603
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not relevant to this PR, but I'm getting a bunch of warnings like this for these two plugins.
> 
> ```
> Warning: In /nix/store/milahyvgak2ym1d5hk2zyl7pbljljjs7-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins/wayland-shell-integration/libwl-shell.so:
>   Plugin uses incompatible Qt library (5.15.0) [release] ((null):0, (null))   nqqjc2vn-systemd-253.3-dev
> ...
> Warning: In /nix/store/milahyvgak2ym1d5hk2zyl7pbljljjs7-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins/wayland-graphics-integration-client/libxcomposite-glx.so:
>   Plugin uses incompatible Qt library (5.15.0) [release] ((null):0, (null))   1.29-dev/include -I/nix/st
> ```
> 
> @pbek are you aware of this?

This is not specific to `qownnotes`, see #227795.
