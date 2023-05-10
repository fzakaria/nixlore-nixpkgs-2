From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Wed, 10 May 2023 09:58:44 +0000
Message-ID: <230895.c1541838942@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1541838942
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that `nix profile install` doesn't take care of activation scripts like `nixos-rebuild` and `home-manager switch`. This is inherited by `nix profile`'s design. I'm not sure there's much that can be done besides perhaps documenting this.
