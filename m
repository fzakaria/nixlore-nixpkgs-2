From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications installed via nix-env crashes outside nixos
Date: Wed, 08 Jul 2020 18:20:46 +0000
Message-ID: <92579.c655679898@nixpkgs.nixlore.dev>
In-Reply-To: <92579@nixpkgs.nixlore.dev>
References: <92579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92579#issuecomment-655679898
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fontconfig are the result of applications reading from `/etc/fonts/fonts.conf`, whose contents are outside of Nix' control on non-NixOS, so font rendering might be in various stages of brokennes and pretty much dependent on your system - there's not much we can do here unfortunately.
