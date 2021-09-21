From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq-desktop: BUG: Could not connect to running Tor: Error reply: Invalid key type
Date: Tue, 21 Sep 2021 10:09:27 +0000
Message-ID: <138786.c923831775@nixpkgs.nixlore.dev>
In-Reply-To: <138786@nixpkgs.nixlore.dev>
References: <138786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138786#issuecomment-923831775
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the Nix expression you're using to install bisq?

I'm installing from `configuration.nix` using Home manager module:
```
home.packages = with pkgs; [
      hledger
      tdesktop
      unstable.bisq-desktop
]
```
