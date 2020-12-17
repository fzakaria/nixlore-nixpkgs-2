From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPCS3 not building
Date: Thu, 17 Dec 2020 09:47:53 +0000
Message-ID: <106955.c747331191@nixpkgs.nixlore.dev>
In-Reply-To: <106955@nixpkgs.nixlore.dev>
References: <106955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106955#issuecomment-747331191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try using the latest master commit for rpcs3?
Something like `nix-shell -p rpcs3 -I nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz` should work.
