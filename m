From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-horizon-client
Date: Wed, 23 Aug 2023 19:46:22 +0000
Message-ID: <249051.c1690541965@nixpkgs.nixlore.dev>
In-Reply-To: <249051@nixpkgs.nixlore.dev>
References: <249051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249051#issuecomment-1690541965
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you run this?
```
NIXPKGS_ALLOW_UNFREE=1 nix build -L --impure nixpkgs/nixos-unstable#hello-unfree
```
