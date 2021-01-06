From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Wed, 06 Jan 2021 09:05:38 +0000
Message-ID: <107721.c755176832@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-755176832
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have access to another setup - ubuntu18+"nix-as-package-manager", also following nixpkgs-unstable. That machine has traces of its own texlive that I can not remove (I do not know if it is relevant in context of nix-build, but it was worth mentioning). The derivation builds just fine on that machine, too. It seems that there is an unexplored quirk of wsl setup hiding somehwere...

Unfortunately, my nix skills are not keen enough to pinpoint the exact difference between evaluations that cause the failure on one machine and success on another. I noticed however that the list of "derivations to be built" is different. Is it normal?
