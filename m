From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan: Unbreak the package
Date: Sat, 24 Oct 2020 12:05:36 +0000
Message-ID: <101543.c715905433@nixpkgs.nixlore.dev>
In-Reply-To: <101543@nixpkgs.nixlore.dev>
References: <101543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101543#issuecomment-715905433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a way to test this later?

I can't really fiddle with network right now. Sorry.

> How come that libreswan ever worked on darwin?

This is like this since 2016 https://github.com/nixos/nixpkgs/blob/69d8cb4a6bf85b2a6546a20a9e8b9c9c0f2943ec/pkgs/tools/networking/libreswan/default.nix and probably no one ever tested it on darwin. I think it is save to remove darwin platform.

@r-burns Can maybe you help out?
