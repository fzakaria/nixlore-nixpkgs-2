From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nutstore
Date: Mon, 12 May 2025 20:10:04 +0000
Message-ID: <242013.c2873852289@nixpkgs.nixlore.dev>
In-Reply-To: <242013@nixpkgs.nixlore.dev>
References: <242013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242013#issuecomment-2873852289
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that Nutstore itself does not seem to be open-source software: instead, only the *Nautilus extension* is open-source, which IMO is very unusual for what is otherwise yet another piece of proprietary software. My suspicion is that they've taken code from other Nautilus extensions, and have to license the extension under the terms of GPLv2. Still very weird nonetheless.

Unfortunately though for the purposes of Nixpkgs, none of the download links seem to be versioned in any way, which means that the source of the package is unreproducible. We could host the source archive of the extension (but not Nutstore itself!) ourselves but then... what's the point?
