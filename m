From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Wed, 19 Aug 2020 01:18:16 +0000
Message-ID: <94862.c675796826@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-675796826
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry this took me so long to circle back to. I've pushed another copy which actually builds now... [here](https://github.com/aanderse/nixpkgs/commit/6df023ffc3825c40999bdec27752f8ffeb70e1b4).

Maybe @Infinisil wants to take a quick look over this module and offer some helpful advice in general, and specifically for the 2 problematic lines:
```
      packetbeat = {
        interfaces.device = "any";

        # FIXME: these are the 2 problem lines
        # flows = cfg.flows;
        # protocols = cfg.protocols;
      };
```
