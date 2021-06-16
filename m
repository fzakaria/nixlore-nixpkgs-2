From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools not properly wrapped
Date: Wed, 16 Jun 2021 12:33:01 +0000
Message-ID: <126873.c862340793@nixpkgs.nixlore.dev>
In-Reply-To: <126873@nixpkgs.nixlore.dev>
References: <126873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126873#issuecomment-862340793
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is working as intended, since this `nix-shell` invocation produces a build environment for clang-tools, not a development environment with clang-tools in it. You'll probably want to use [mkShell](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-mkShell) for the latter.
