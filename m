From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 05 Apr 2023 07:54:07 +0000
Message-ID: <206983.c1497071712@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1497071712
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good, thanks! (Can't make this a GitHub approval, since I'm the original author of the PR)

All tests pass on my machine:
```bash
nix build -f ./nixpkgs "netbox.tests.netbox"
NIXPKGS_ALLOW_INSECURE=1 nix build -f ./nixpkgs "netbox_3_3.tests.netbox"
```
---

Result of `nixpkgs-review pr 206983` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_3

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- netbox
