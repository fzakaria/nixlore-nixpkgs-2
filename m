From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.38.0 -> 1.0.0
Date: Sun, 30 Jul 2023 03:19:57 +0000
Message-ID: <246116.c1657005671@nixpkgs.nixlore.dev>
In-Reply-To: <246116@nixpkgs.nixlore.dev>
References: <246116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246116#issuecomment-1657005671
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we were discussing on `#nodejs:nixos.org` about a different approach, using `stdenv.mkDerivation` directly and forgoing `mkYarnPackage`.

an example is here
https://gist.github.com/gdamjan/08901abe49baadf083034e93ed32ccbe

Let's discuss which is better!?
