From: "BaoPham92" <BaoPham92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Mon, 05 Jul 2021 18:20:22 +0000
Message-ID: <95903.c874270128@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-874270128
X-GitHub-Login: BaoPham92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following previous comments of attempts at a successful build, this is my attempt trying the latest release.

MacOs M1 BigSur 11.4 running latest Nix 2.3.14 ```nix-shell``` so I can setup a cabal build. The process has not introduced any of the previous mentioned errors.

I'm able to do a proper ```sh <(curl -L https://nixos.org/nix/install) --daemon```.

Only persistent error I tend to run into even with different build attempts previously is:
```
error: cannot coerce null to a string, at /nix/store/sdjxjsd5phr225rs2qzklj2xci0c9gr0-source/pkgs/stdenv/generic/make-derivation.nix:192:19
```
Which I had attempted to resolve [here](https://github.com/LnL7/nix-darwin/issues/334#issuecomment-874239731) with listed attempts & clean installs. I'm pretty new to Nix, its a bit difficult to understand if this would be the OS compatibility being a factor for producing the error.
