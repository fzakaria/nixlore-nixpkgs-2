From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 05 Sep 2020 10:47:32 +0000
Message-ID: <96005.c687588980@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687588980
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, the values in the tuple would be opaque strings, so maybe it should be
``{ packageName = "..."; binaryName = "..."; }``
