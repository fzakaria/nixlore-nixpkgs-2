From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Sat, 25 Sep 2021 09:18:33 +0000
Message-ID: <139306.c927093414@nixpkgs.nixlore.dev>
In-Reply-To: <139306@nixpkgs.nixlore.dev>
References: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306#issuecomment-927093414
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you tell the bot to create a backports PR, I think this one does not work with nixos-21.05:
 error: The option `hardware.wirelessRegulatoryDatabase' does not exist. Definition values:
```
        - In `/nix/store/nn44ax0qwddg72ykzh9vnqmwhn1fn79k-source/nixos/modules/services/networking/networkmanager.nix':
            {
              _type = "if";
              condition = true;
              content = true;
            }
```
If there is no other way I can also check against unstable.
