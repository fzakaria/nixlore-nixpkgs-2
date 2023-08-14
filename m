From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-horizon-client
Date: Mon, 14 Aug 2023 14:36:21 +0000
Message-ID: <249051.c1677443035@nixpkgs.nixlore.dev>
In-Reply-To: <249051@nixpkgs.nixlore.dev>
References: <249051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249051#issuecomment-1677443035
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command appears to be running the app directly from the master branch.

The following works for me, try this:
```
env NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/nixos-unstable#vmware-horizon-client
```
