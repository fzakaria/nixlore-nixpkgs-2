From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LanguageTool builder fails with exit code 141
Date: Sat, 29 Oct 2022 15:40:51 +0000
Message-ID: <197785.c1295876081@nixpkgs.nixlore.dev>
In-Reply-To: <197785@nixpkgs.nixlore.dev>
References: <197785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197785#issuecomment-1295876081
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds successfully on my system. If you have a git checkout could you try to run
```
cd path-to-your-nixos-checkout/nixos/tests
nix-build languagetool.nix 
```
This builds a VM with `LanguageTool` and checks it.
