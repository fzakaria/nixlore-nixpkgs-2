From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Sat, 20 Nov 2021 01:13:13 +0000
Message-ID: <146670.c974565732@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-974565732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the value of `$XDG_CURRENT_DESKTOP`? If it is not [one of these](https://github.com/emersion/xdg-desktop-portal-wlr/blob/3ee4c5cca2c5f840e354b8bcd82e4ab10b1a6e82/wlr.portal#L4), GTK portal might take precedence.

Also @colemickens might know better.
