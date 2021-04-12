From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Mon, 12 Apr 2021 05:12:47 +0000
Message-ID: <118781.c817485400@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-817485400
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I found was that fixCmakeFiles was actually applied to `cmake` unconditionally:
https://github.com/NixOS/nixpkgs/blob/61886ca7b264a83dad1bcdf10d1a6965aab6556f/pkgs/development/tools/build-managers/cmake/default.nix#L62
