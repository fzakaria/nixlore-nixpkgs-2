From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.2.0 -> 2.2.1
Date: Sun, 18 Dec 2022 20:20:37 +0000
Message-ID: <205099.r1222083482@nixpkgs.nixlore.dev>
In-Reply-To: <205099@nixpkgs.nixlore.dev>
References: <205099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205099#pullrequestreview-1222083482
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested build and run on x86_64-linux and arm64-linux (pinebook pro), with:

```
NIXKPGS_ALLOW_UNFREE=1 nix build --impure github:ddelabru/nixpkgs/vcv-rack#vcv-rack
```

NB: VCV still cannot run on the PBP due to the lack of opengl backend. But the binary builds and runs successfully until it tries creating a window. It's not related to VCV

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
