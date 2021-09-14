From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] element-desktop: apply patch to run on Wayland
Date: Tue, 14 Sep 2021 07:25:08 +0000
Message-ID: <137672.c918883846@nixpkgs.nixlore.dev>
In-Reply-To: <137672@nixpkgs.nixlore.dev>
References: <137672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137672#issuecomment-918883846
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! :+1:

```console
$ result/bin/element-desktop --enable-features=UseOzonePlatform,WebRTCPipeWireCapturer --ozone-platform=wayland
```

![Screenshot from 2021-09-14 09-24-39](https://user-images.githubusercontent.com/1903556/133213735-39395e1b-6743-43f5-b0ea-73253577fa78.png)
