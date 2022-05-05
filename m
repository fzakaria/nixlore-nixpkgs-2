From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix cross-compilation
Date: Thu, 05 May 2022 01:11:20 +0000
Message-ID: <171579.c1118074308@nixpkgs.nixlore.dev>
In-Reply-To: <171579@nixpkgs.nixlore.dev>
References: <171579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171579#issuecomment-1118074308
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix vulkan-loader via:

```
 nix-build . --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' -A vulkan-loader
```
