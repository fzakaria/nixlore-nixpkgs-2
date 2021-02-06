From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: fix darwin output sha
Date: Sat, 06 Feb 2021 22:45:26 +0000
Message-ID: <107333.c774554785@nixpkgs.nixlore.dev>
In-Reply-To: <107333@nixpkgs.nixlore.dev>
References: <107333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107333#issuecomment-774554785
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this for a while, but just double-checked in a local copy of this branch and `nix-build --expr '(import ./default.nix {}).callPackage ./pkgs/development/tools/build-managers/bloop {}'` built this successfully - LGTM
