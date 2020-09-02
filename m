From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Wed, 02 Sep 2020 01:21:51 +0000
Message-ID: <96910.c685224419@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-685224419
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't gotten a chance to look at this, but wordpress can actually be served mostly read-only, from the nix store. One component that comes in handy for that is [this ~abomination~](https://git.helsinki.tools/helsinki-systems/wp4nix)beautiful piece of technology. It gives you each and every wordpress theme and plugin as a nix derivation.
