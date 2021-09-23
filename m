From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: 0.12.0
Date: Thu, 23 Sep 2021 08:59:43 +0000
Message-ID: <138957.c925626186@nixpkgs.nixlore.dev>
In-Reply-To: <138957@nixpkgs.nixlore.dev>
References: <138957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138957#issuecomment-925626186
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alerque don't forget next time to rename the `preConfigure` hook to `postPatch`:

https://github.com/sile-typesetter/sile/blob/326afbda8861982ffa85030d934141ed6691f21c/flake.nix#L56-L58
