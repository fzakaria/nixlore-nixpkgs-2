From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 14:24:21 +0000
Message-ID: <132325.c894805588@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894805588
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, even `nix-shell --pure -p coreutils` sets various variables including `CC`, even in a container made with `docker run -it --rm nixos/nix`.  After all, `nix-shell --pure` reproduces an “environment that more closely corresponds to the ‘real’ Nix build”, rather than a shell of a fresh install of NixOS .
