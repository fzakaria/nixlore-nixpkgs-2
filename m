From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 12:23:10 +0000
Message-ID: <137998.c919971558@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-919971558
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay got it. This is the exact reproducer you just need to push it somewhere and then clone the remote. See https://github.com/mohe2015/nixpkgs-137998-reproducer
```bash
git clone https://github.com/mohe2015/nixpkgs-137998-reproducer.git
cd nixpkgs-137998-reproducer/
nix build .#hello
```
reproduces.

Edit: I won't work on a fix for now but now it should be easy to reproduce.
