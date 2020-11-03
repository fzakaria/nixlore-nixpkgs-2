From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 03 Nov 2020 07:20:15 +0000
Message-ID: <91930.c720948494@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-720948494
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guix has a Julia package and it works quite well. Perhaps some ideas can be borrowed from there: [git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/julia.scm](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/julia.scm)

I tried to copy their expressions in https://github.com/NixOS/nixpkgs/pull/98043 and it doesn't work yet, but there's also another seemingly working attempt by @cstich at https://github.com/NixOS/nixpkgs/pull/101933 .
