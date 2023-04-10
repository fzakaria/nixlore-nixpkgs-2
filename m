From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: furtherance breaks on startup
Date: Mon, 10 Apr 2023 07:38:08 +0000
Message-ID: <225010.c1501505793@nixpkgs.nixlore.dev>
In-Reply-To: <225010@nixpkgs.nixlore.dev>
References: <225010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225010#issuecomment-1501505793
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the source of the problem is described here: https://github.com/NixOS/nixpkgs/pull/217069/files

> The fix is to upgrade gtk-rs to >= 0.5.3.

Since lakoliu upgraded the version upstream 3 weeks ago (see https://github.com/lakoliu/Furtherance/commit/dff62a9e31ff85305eb2d70b036ee25c90e4feeb) I think we just have to bump the version to 1.7 and we should be golden :-)

(I just tested it, and at least locally, I got it working by just swapping out the version number and sha hashes)
