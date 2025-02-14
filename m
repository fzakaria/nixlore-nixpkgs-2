From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtbase
Date: Fri, 14 Feb 2025 11:21:58 +0000
Message-ID: <228371.c2659042511@nixpkgs.nixlore.dev>
In-Reply-To: <228371@nixpkgs.nixlore.dev>
References: <228371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228371#issuecomment-2659042511
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LovingMelody 

While trying to build qt base with 
```nix
  nixpkgs.hostPlatform = {
    system = "x86_64-linux";
    gcc = {
      arch = "rocketlake";
      tune = "rocketlake";
    };
  };
```
I get the same error about 'qFloatToFloat16_fast' redefinition

Please tell us how and with which cflags you have successfully built QTBase5 :'(
