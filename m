From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/systemd: Handle template overrides"
Date: Fri, 19 Mar 2021 12:56:37 +0000
Message-ID: <116823.c802814113@nixpkgs.nixlore.dev>
In-Reply-To: <116823@nixpkgs.nixlore.dev>
References: <116823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116823#issuecomment-802814113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, individual (matching-platform) tests are fairly easy now, I believe:
```bash
nix build -f. nixosTests.containers-ip
```
