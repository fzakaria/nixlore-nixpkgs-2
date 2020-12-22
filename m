From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Tue, 22 Dec 2020 14:17:24 +0000
Message-ID: <107067.c749561257@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-749561257
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MartinX3 considering the comment in https://github.com/systemd/systemd/issues/18025#issuecomment-748639581, this seems to be only happening when systemd-resolved is enabled, and [DNSOverTLS=](https://www.freedesktop.org/software/systemd/man/resolved.conf.html#DNSOverTLS=) is enabled too.

Both aren't enabled by default in NixOS, so I'm not sure if it's too much of a regression for now.

@petabyteboy could you reproduce the bug without setting `DNSOverTLS=`?
