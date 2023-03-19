From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: fix invalid version number
Date: Sun, 19 Mar 2023 11:40:27 +0000
Message-ID: <222004.c1475221101@nixpkgs.nixlore.dev>
In-Reply-To: <222004@nixpkgs.nixlore.dev>
References: <222004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222004#issuecomment-1475221101
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222004` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tailscale

Before:
```sh
nix run .#tailscale -- --version | head -n1
1.36.2
```
After:
```sh
results/tailscale/bin/tailscale --version | head -n1
1.38.1
```
