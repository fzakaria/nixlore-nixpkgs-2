From: "mxkrsv" <mxkrsv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 27 May 2024 10:03:40 +0000
Message-ID: <259641.c2133129780@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2133129780
X-GitHub-Login: mxkrsv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I copied the flake text into flake.nix, saved it, (in my /etc/nixos directory), and ran 'sudo nixos rebuild --switch'.

That's not how flakes work. You've just replaced your system with nixos-cosmic flake. You have to add nixos-cosmic to your own system flake's inputs instead.
