From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Thu, 18 Jun 2020 15:20:14 +0000
Message-ID: <90705.c646091251@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-646091251
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so I'm running KDE, which sets the default fonts to Noto / Hack: https://github.com/NixOS/nixpkgs/blob/a5a52e8c73ed2bb52b5fcb0bc93a77769412e72e/nixos/modules/services/x11/desktop-managers/plasma5.nix#L322-L327

DejaVu is available, because x11 is enabled: https://github.com/NixOS/nixpkgs/blob/a5a52e8c73ed2bb52b5fcb0bc93a77769412e72e/nixos/modules/services/x11/xserver.nix#L811

But it isn't what fontconfig is choosing.

Incidentally it seems Noto has the characters too, in "Noto Sans Symbols2", but FC isn't using that either.
