From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 19 Aug 2022 19:44:51 +0000
Message-ID: <168092.c1221038754@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1221038754
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I am super new to NixOS. Is there a way for me to use this package even without it getting merged? I really need it.

@denismaciel I researched that a bit today and was able to use `pkgs.callPackage (import <custom-pkg>) { };` to accomplish that.
