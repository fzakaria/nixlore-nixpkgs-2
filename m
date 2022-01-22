From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `reanimate-svg` Haskell package is broken due to failing tests
Date: Sat, 22 Jan 2022 03:10:40 +0000
Message-ID: <153078.c1019028349@nixpkgs.nixlore.dev>
In-Reply-To: <153078@nixpkgs.nixlore.dev>
References: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078#issuecomment-1019028349
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a tangential note, if anyone is looking to volunteer for a fix, we also need to build `ffmpeg` with librsvg support. 

https://github.com/srid/anima/blob/c9e11557ed269f250f3bef2449f106384d7e0103/flake.nix#L32-L42
