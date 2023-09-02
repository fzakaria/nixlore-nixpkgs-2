From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Sat, 02 Sep 2023 09:57:13 +0000
Message-ID: <252845.c1703786267@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-1703786267
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the terminal emulator claims to support sixel out of the box, I would just use overridden vte internally in the emulator derivation.

Yes, that what I do for blackbox in https://github.com/NixOS/nixpkgs/pull/248682. Not sure about xfce terminal. Local override is good for one package but I thought it's better to use the same unstable vte everywhere.
