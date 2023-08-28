From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS is missing virtual camera functionality
Date: Mon, 28 Aug 2023 22:36:18 +0000
Message-ID: <251655.c1696519655@nixpkgs.nixlore.dev>
In-Reply-To: <251655@nixpkgs.nixlore.dev>
References: <251655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251655#issuecomment-1696519655
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the button in OBS with the following in `/etc/nixos/configuration.nix`:
```nix
boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
boot.kernelModules = [
  "v4l2loopback"
];
```
