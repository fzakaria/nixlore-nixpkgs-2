From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Sat, 25 Dec 2021 01:24:50 +0000
Message-ID: <152029.c1000955782@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1000955782
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already migrated my config to it, using:

```nix
  disabledModules = [ "services/networking/adguardhome.nix" ];
  imports = [ ../../nixpkgs/nixos/modules/services/networking/adguardhome.nix ]; # This is a relative path to my nixpkgs checkout
```

Redeploying didn't result in any new closures, so your changes give identical results.
