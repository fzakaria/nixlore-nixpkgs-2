From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-{agent,cnix-expr,cnix-store}: bump nix pin to 2_12
Date: Sun, 22 Jan 2023 14:21:08 +0000
Message-ID: <208233.c1399502292@nixpkgs.nixlore.dev>
In-Reply-To: <208233@nixpkgs.nixlore.dev>
References: <208233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208233#issuecomment-1399502292
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found vorking variant:
```
  nixpkgs.overlays = [
    (self: super: rec {
      cachix = super.cachix.override { inherit nix; };
      nix = super.nix.override { withAWS = false; };
    })
  ];

```
