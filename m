From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sun, 02 Oct 2022 23:51:54 +0000
Message-ID: <193903.c1264767072@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264767072
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that the manual explicitly documents name ([nixos.org/manual/nixpkgs/unstable/#what-if-your-favourite-vim-plugin-isnt-already-packaged](https://nixos.org/manual/nixpkgs/unstable/#what-if-your-favourite-vim-plugin-isnt-already-packaged)) I don't think it's a good idea to drop name unless absolutely necessary, or this will lead to unnecessary breakages on many private packages.

The easy way out is to replace `pname` with `lib.getName` as was done before and update the manual to use pname 
I wonder how many private plugins are are out there (my guess is few), also I thought I would mention this method to maintain out-of-tree plugins https://nixos.org/manual/nixpkgs/unstable/#id-1.5.8.36.11  .
