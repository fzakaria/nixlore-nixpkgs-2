From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Wed, 12 Jul 2023 23:15:25 +0000
Message-ID: <240435.c1633322941@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1633322941
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Both `nix-build -A pkgsCross.gnu64-with-xcode.bash`
>
> We need test cases that work for people without darwin systems.

Sorry it's a bit confusing,`gnu64` is a linux system, so `gnu64-with-xcode` is also a linux system, except it has some Xcode related attrs set. I intentionally chose the Xcode attrs to set because I expect all the linux codepaths to ignore them.
