From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PoC: darwin.apple_sdk_11_0.gcc12Stdenv: init
Date: Sat, 11 Feb 2023 13:24:50 +0000
Message-ID: <215059.c1426768733@nixpkgs.nixlore.dev>
In-Reply-To: <215059@nixpkgs.nixlore.dev>
References: <215059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215059#issuecomment-1426768733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So does the latest version of signalbackup-tools not work with Clang at all?

Nope, it doesn't work with `clang14Stdenv` or `clang15Stdenv`, and that's why I simply marked it as broken in #215791.

It does work with `gcc12Stdenv`, however, but I haven't tested it on x86_64-darwin.
