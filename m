From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonwlan: init WoWLAN service
Date: Thu, 06 Jun 2024 16:00:42 +0000
Message-ID: <135063.c2152885706@nixpkgs.nixlore.dev>
In-Reply-To: <135063@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063#issuecomment-2152885706
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this, anyway, 
```nix
networking.interfaces.wlp2s0.wakeOnLan.policy = [
    "magic"
  ];
networking.interfaces.wlp2s0.wakeOnLan.enable = true; 
```
 Doesn't work, I can now only do `iw phy0 wowlan enable magic-packet` on boot to use WoWLAN
