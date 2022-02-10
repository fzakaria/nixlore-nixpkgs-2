From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 10 Feb 2022 19:10:09 +0000
Message-ID: <131891.c1035361150@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-1035361150
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just pushed some last minute changes:

 * Add `nullglob` to `make-darwin-bundle`.  This stops the glob pattern being emitted as an icon name if the glob doesn't match any files in the resource directory.
 * Add support for converting pixmaps (XPM) files.
