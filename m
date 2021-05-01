From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: pynvim is disabled with python < 3.4
Date: Sat, 01 May 2021 21:11:38 +0000
Message-ID: <121419.c830695154@nixpkgs.nixlore.dev>
In-Reply-To: <121419@nixpkgs.nixlore.dev>
References: <121419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121419#issuecomment-830695154
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build pythonPackages.pynvim -f channel:nixos-unstable` seems to build ? 
This is going to break the setup for users running remote python2 plugins (I dont know any but still)

EDIT: that's recent, see https://github.com/NixOS/nixpkgs/pull/121419 for a better PR maybe
