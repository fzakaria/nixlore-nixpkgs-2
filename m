From: "StrictlyMonad" <StrictlyMonad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard-jh package: Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Date: Sun, 21 May 2023 13:17:08 +0000
Message-ID: <229659.c1556178196@nixpkgs.nixlore.dev>
In-Reply-To: <229659@nixpkgs.nixlore.dev>
References: <229659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229659#issuecomment-1556178196
X-GitHub-Login: StrictlyMonad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heinwol adding the `postFixup` solution you provided in your comment seems to fix the issue where `cb` is unable to copy/paste content to system clipboard.

Might want to submit that change to the nix-package.
