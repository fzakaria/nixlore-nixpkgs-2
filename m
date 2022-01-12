From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sumneko-lua-language-server build fails on a Darwin system
Date: Wed, 12 Jan 2022 01:54:44 +0000
Message-ID: <153804.c1010551738@nixpkgs.nixlore.dev>
In-Reply-To: <153804@nixpkgs.nixlore.dev>
References: <153804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153804#issuecomment-1010551738
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d 
https://github.com/NixOS/nixpkgs/blob/bb600e55287c6e12211af536bc134b2bc2251500/pkgs/top-level/darwin-packages.nix#L45
~Is this related? x86_64 and aarch64 use a different version of `pkgs.darwin.apple_sdk`.~

-> This is not related, I built with `apple_sdk_11_0` and it reproduced same error.
