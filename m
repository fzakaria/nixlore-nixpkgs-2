From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjfxwebkit.so missing in jdk in unstable channel
Date: Sun, 27 Feb 2022 21:35:05 +0000
Message-ID: <162064.c1053689772@nixpkgs.nixlore.dev>
In-Reply-To: <162064@nixpkgs.nixlore.dev>
References: <162064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162064#issuecomment-1053689772
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because openjfx17 is [built without webkit](https://github.com/nixos/nixpkgs/blob/master/pkgs/development/compilers/openjdk/openjfx/17.nix#L70) atm.
