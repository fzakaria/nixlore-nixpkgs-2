From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betaflight-configurator: 10.7.0 -> 10.7.1
Date: Sun, 28 Nov 2021 14:32:40 +0000
Message-ID: <143545.c981095694@nixpkgs.nixlore.dev>
In-Reply-To: <143545@nixpkgs.nixlore.dev>
References: <143545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143545#issuecomment-981095694
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work unfortunately. Some of [the changes since 10.7.0 ](https://github.com/betaflight/betaflight-configurator/compare/10.7.0...10.7.1) broke the serial API. Automatic detection of serial devices doesn't work, neither does selecting a device explicitly over the `manual` text-field. I also tried running it in `nwjs_0_12`, still it doesn't work. The app is basically useless without the capability to interface serial ports.

__Any clues welcome!__
