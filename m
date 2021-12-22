From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Wed, 22 Dec 2021 20:34:36 +0000
Message-ID: <151234.c999861078@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999861078
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 ok, I misunderstood your previous comment then, so should I change it to this?:
```nix
  wlroots = wlroots_0_15;
  wlroots_0_12 = callPackage ../development/libraries/wlroots/0.12.nix {};
  wlroots_0_14 = callPackage ../development/libraries/wlroots/0.14.nix {
    inherit (xorg) xcbutilrenderutil;
  };
  wlroots_0_15 = callPackage ../development/libraries/wlroots/0.15.nix {
    inherit (xorg) xcbutilrenderutil;
  };
```
