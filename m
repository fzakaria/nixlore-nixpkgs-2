From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Sun, 04 Jul 2021 14:40:13 +0000
Message-ID: <108246.c873604026@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-873604026
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like the same cause, but I figured that it might be useful to add that I ran into the same exact problem when i mispelled the name of "my-package" in `haskellPackages.callCabal2nix "my-package" ./. {}`
