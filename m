From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-cli: 0.5.0 -> metal-cli 0.6.0
Date: Sun, 31 Oct 2021 21:52:33 +0000
Message-ID: <142878.c955797866@nixpkgs.nixlore.dev>
In-Reply-To: <142878@nixpkgs.nixlore.dev>
References: <142878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142878#issuecomment-955797866
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone help me understand -> This doesn't build?

```
❯ nix build github:teutat3s/nixpkgs/36587c22b381af8b65a71d3355537e245fb9651e#legacyPackages.x86_64-linux.metal-cli
error: builder for '/nix/store/3669zf5dszz1x897k2sy00d7jy8dail7-metal-cli-0.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > Building subPackage ./internal/projects
       > Building subPackage ./internal/ssh
       > Building subPackage ./internal/twofa
       > Building subPackage ./internal/users
       > Building subPackage ./internal/vlan
       > Building subPackage ./tests
       > github.com/equinix/metal-cli/tests
       > go build github.com/equinix/metal-cli/tests: no non-test Go files in /build/source/tests
       > installing
       > ln: failed to create symbolic link '/nix/store/d0vvm75yfj60x7vjvwb5xgzc28dnsv3h-metal-cli-0.6.0/bin/metal': File exists
       For full logs, run 'nix log /nix/store/3669zf5dszz1x897k2sy00d7jy8dail7-metal-cli-0.6.0.drv'.

~ 27s

```
