From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sun, 20 Nov 2022 00:00:09 +0000
Message-ID: <197188.c1320995142@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320995142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svobot Then please try to enable `services.gnome.at-spi2-core.enable = true;`

And I would ask everyone else to do the same.

I discovered [one more issue](https://matrix.to/#/!cNidGyVPWrnZfTbNoA:matrix.org/$166889916879097lKjlw:matrix.org?via=gnome.org&via=matrix.org&via=kde.org) that could be causing it (possibly related to mesa/llvmpipe driver in qemu) but hopefully, for most of you all, it will be just the accessibility bus.
