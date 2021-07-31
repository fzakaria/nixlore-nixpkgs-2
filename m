From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre doesn't run
Date: Sat, 31 Jul 2021 23:08:47 +0000
Message-ID: <132045.c890414848@nixpkgs.nixlore.dev>
In-Reply-To: <132045@nixpkgs.nixlore.dev>
References: <132045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132045#issuecomment-890414848
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't a bug that this package's default state is to not run? Why not make GL-depending packages use nixGL by default?

Yes, it's a bug. My guess is that the problems would be that nixGL is inherently impure, or that adding it to every OpenGL package might require adding every possible driver into the closure.
