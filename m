From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard crashes: Could not find the Qt platform plugin "xcb"
Date: Sun, 11 Oct 2020 00:32:21 +0000
Message-ID: <99458.c706630618@nixpkgs.nixlore.dev>
In-Reply-To: <99458@nixpkgs.nixlore.dev>
References: <99458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99458#issuecomment-706630618
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TeXmacs is unrelated. The problem here is that the package uses another qt5 version than pyqt5.
> The TeXmacs package uses still qt4, which isn't overridden in `python*Packages`.

@jorsn Yes, you are right indeed. I forgot #84816 had not been merged yet, so this is probably just an issue for me at the moment. Will update my PR with the fix from #99956 and hope I can find someone with commit right this time around.
