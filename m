From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Mon, 11 Jan 2021 08:07:35 +0000
Message-ID: <108289.c757690188@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-757690188
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does a default session of `none+bspwm` mean?

mini-greeter(and I assume tiny-greeter) just uses lightdm's default-session functionality, which requires a matching `XYZ.desktop` file in `/usr/share/xsessions/`
