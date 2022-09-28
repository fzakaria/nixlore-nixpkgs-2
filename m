From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ should not statically link with the standard C++ library by default
Date: Wed, 28 Sep 2022 02:56:27 +0000
Message-ID: <192665.c1260321486@nixpkgs.nixlore.dev>
In-Reply-To: <192665@nixpkgs.nixlore.dev>
References: <192665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192665#issuecomment-1260321486
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed. `nix-support/cc-ldflags` is being set incorrectly somewhere in https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/cc-wrapper. I've been digging around a lot in there recently and would be happy to fix it, unless you want to take a crack!
