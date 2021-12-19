From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: set LEAN_CC to stdenv cc
Date: Sun, 19 Dec 2021 16:39:08 +0000
Message-ID: <151328.c997422561@nixpkgs.nixlore.dev>
In-Reply-To: <151328@nixpkgs.nixlore.dev>
References: <151328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151328#issuecomment-997422561
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point in the future, we should also think about avoid breakage due to garbage-collection.  I don't think this PR makes it worse though, since the stdenv compiler will probably change as rarely as the libc.
