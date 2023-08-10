From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Thu, 10 Aug 2023 05:55:18 +0000
Message-ID: <248187.c1672599738@nixpkgs.nixlore.dev>
In-Reply-To: <248187@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#issuecomment-1672599738
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248187` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- azure-cli
- azure-cli.dist

For me its actually '/nix/store/hxk8vznqar824ip415vhbipdpq98kr5p-python3.10-msal-1.20.0.drv'
that fails just now (a dependency).
> ERROR: Could not find a version that satisfies the requirement cryptography<41,>=0.6 (from msal) (from versions: none)
> ERROR: No matching distribution found for cryptography<41,>=0.6
>
