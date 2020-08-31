From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Mon, 31 Aug 2020 10:02:32 +0000
Message-ID: <95194.c683686428@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-683686428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok never mind, it uses modulesPath anyway these days. You probably meant the case where people already have a generated hardware-configuration.nix.. I guess they can just regenerate it then?

You're absolutely right! I actually generated a fresh config in my temporary `/mnt` mount, but I used the default `nixos-generate-config` from my 20.03 system for that purpose, so never mind then :)
