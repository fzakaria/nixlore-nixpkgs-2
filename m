From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Fri, 03 Nov 2023 13:22:04 +0000
Message-ID: <185234.c1792428314@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1792428314
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if anyone still needs convincing that the current naming is unintuitive, but anyway, [here](https://github.com/NixOS/nixpkgs/tree/eedc941361fb1ac1f7c3d240f38b933c41958a59/pkgs/tools/nix/nixos-option/nixos-option.cc#L468)'s an example that has tripped me up since forever: "The option $x is used but not defined".

For me, defined in this context means the same as declared, **unless** I've somehow discovered the specific naming scheme the module system uses, which is highly unlikely.

So this is just another data-point in favor of a rename that doesn't use common use terms in a slightly different way.
