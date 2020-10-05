From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard crashes: Could not find the Qt platform plugin "xcb"
Date: Mon, 05 Oct 2020 12:39:03 +0000
Message-ID: <99458.c703604387@nixpkgs.nixlore.dev>
In-Reply-To: <99458@nixpkgs.nixlore.dev>
References: <99458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99458#issuecomment-703604387
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TeXmacs is unrelated. The problem here is that the package uses another qt5 version than pyqt5.
The TeXmacs package uses still qt4, which isn't overridden in `python*Packages`.
