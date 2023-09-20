From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Wed, 20 Sep 2023 07:08:34 +0000
Message-ID: <255802.c1727098686@nixpkgs.nixlore.dev>
In-Reply-To: <255802@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#issuecomment-1727098686
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good.
> 
> Though, is this closed by #256158?

Nope
```console
[nix-shell:~/.cache/nixpkgs-review/pr-256158]$ ./results/webcord-vencord/bin/webcord --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-features=WebRTCPipeWireCapturer --enable-wayland-ime
[50768:0920/160713.285294:FATAL:gpu_init.cc(495)] Passthrough is not supported, GL is egl, ANGLE is
[WebSocket] ポート6464にてListenしています。
[アップデート] アプリケーションは最新です！
[GPU:133] crashed
[50825:0920/160714.049269:FATAL:gpu_init.cc(495)] Passthrough is not supported, GL is egl, ANGLE is
[GPU:133] crashed
[50848:0920/160714.666973:FATAL:gpu_init.cc(495)] Passthrough is not supported, GL is egl, ANGLE is
[GPU:133] crashed
```
