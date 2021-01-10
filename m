From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: download error
Date: Sun, 10 Jan 2021 21:25:39 +0000
Message-ID: <108954.c757546597@nixpkgs.nixlore.dev>
In-Reply-To: <108954@nixpkgs.nixlore.dev>
References: <108954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108954#issuecomment-757546597
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's strange. I just did:

```bash
nix flake update --recreate-lock-file
nixos-rebuild --flake ".#kartoffel" switch
```
Is that not enought to update a flake-enabled system config?
