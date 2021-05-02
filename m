From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: pynvim is disabled with python < 3.4
Date: Sun, 02 May 2021 14:08:40 +0000
Message-ID: <121419.c830815372@nixpkgs.nixlore.dev>
In-Reply-To: <121419@nixpkgs.nixlore.dev>
References: <121419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121419#issuecomment-830815372
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build pythonPackages.pynvim -f channel:nixos-unstable` seems to build ?
> This is going to break the setup for users running remote python2 plugins (I dont know any but still)
> 
> EDIT: that's recent, see #121419 for a better PR maybe

As said above, the breaking commit is https://github.com/NixOS/nixpkgs/commit/2a00e53bdae84e2aa371384347586c13bf3ed10c. It has been pushed 2 days ago. 

Try running : `nix build -f channel:nixpkgs-unstable pythonPackages.pynvim` to reproduce the evaluation issue.

And if python2 plugin users have an issue, it's because of this commit, not this PR.
