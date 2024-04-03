From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dpc++/c++
Date: Wed, 03 Apr 2024 15:55:15 +0000
Message-ID: <245031.c2034993224@nixpkgs.nixlore.dev>
In-Reply-To: <245031@nixpkgs.nixlore.dev>
References: <245031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245031#issuecomment-2034993224
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently trying to make intel extension for pytorch work and therefore also tried to package dpcpp. I am not really confident that it is fully functional and I am quite unsure about the license and its implications in distributing it via nixpkgs, but if anyone want so collaborate here is what I got so far: https://github.com/MordragT/nixos/tree/master/pkgs/intel-packages. You can try it out with my overlay under `intelPackages.env.mkDerivation`
