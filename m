From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ should not statically link with the standard C++ library by default
Date: Wed, 28 Sep 2022 17:26:06 +0000
Message-ID: <192665.c1261229443@nixpkgs.nixlore.dev>
In-Reply-To: <192665@nixpkgs.nixlore.dev>
References: <192665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192665#issuecomment-1261229443
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the section of the builder that are moving the sanitizer and C++ standard library shared objects into place:

https://github.com/NixOS/nixpkgs/blob/52392d42c156db5b889db7f3cc3e9909e4259b2a/pkgs/development/compilers/gcc/builder.sh#L210

It might be the case that this should be fixed in GCC rather than the compiler wrapper. I don't have a good enough understanding of the cross compilation infrastructure to make that call.
