From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadquery: 2.0 -> 2.0.1
Date: Fri, 27 Nov 2020 11:10:17 +0000
Message-ID: <105131.c734782016@nixpkgs.nixlore.dev>
In-Reply-To: <105131@nixpkgs.nixlore.dev>
References: <105131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105131#issuecomment-734782016
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use cadquery/cq-editor and you can use flakes, then [here is my flake for them](https://github.com/marcus7070/cq-flake).

As far as upgrading the versions in nixpkgs, I've decided against doing that myself. You can see some of my reasons [here](https://github.com/NixOS/nixpkgs/issues/100126#issuecomment-706950187). In addition to what I've said there, I've also recently discovered that `opencascade-occt` has to be built with different flags as well, which would add even more compile time.
