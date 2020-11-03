From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vault: 1.5.4 -> 1.5.5
Date: Tue, 03 Nov 2020 20:49:38 +0000
Message-ID: <102402.c721367454@nixpkgs.nixlore.dev>
In-Reply-To: <102402@nixpkgs.nixlore.dev>
References: <102402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102402#issuecomment-721367454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A nixosTests.vault
error: assertion (stdenv).isLinux failed at /Users/user/nixpkgs2/pkgs/os-specific/linux/kernel/generic.nix:66:1
(use '--show-trace' to show detailed location information)
```

Does not run on darwin.
