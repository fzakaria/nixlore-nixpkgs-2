From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake find_package cannot find files with multi-output derivations
Date: Wed, 12 Aug 2020 02:32:23 +0000
Message-ID: <95232.c672482385@nixpkgs.nixlore.dev>
In-Reply-To: <95232@nixpkgs.nixlore.dev>
References: <95232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95232#issuecomment-672482385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [docs](https://cmake.org/cmake/help/latest/command/include.html) say include should use dynamic scoping so the variable should be carried over to the included `-release.cmake` file
