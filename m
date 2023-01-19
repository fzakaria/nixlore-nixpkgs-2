From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: h-raylib: Raylib bindings for Haskell
Date: Thu, 19 Jan 2023 21:57:08 +0000
Message-ID: <197407.c1397663079@nixpkgs.nixlore.dev>
In-Reply-To: <197407@nixpkgs.nixlore.dev>
References: <197407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197407#issuecomment-1397663079
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is definitely correctly propagated in nixpkgs (and `h-raylib` is working correctly), so I would assume it is an `haskell.nix` issue. Maybe it is ignoring the specified nixpkgs revision or preventing propagation somehow?
