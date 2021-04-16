From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] consul: 1.8.6 -> 1.8.10
Date: Fri, 16 Apr 2021 17:12:59 +0000
Message-ID: <119630.c821318634@nixpkgs.nixlore.dev>
In-Reply-To: <119630@nixpkgs.nixlore.dev>
References: <119630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119630#issuecomment-821318634
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 there were no changes to the dependencies, so the hash matches.

https://github.com/hashicorp/consul/compare/v1.8.6...v1.8.10

```
hash mismatch in fixed-output derivation '/nix/store/va3rfhpllwzwx05rnmx4hffsgg1ikdzr-consul-1.8.10-go-modules':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:1zz3hhngvx7989m73cp5a9j6spg42hgqd9vs8v332fvcr277lyxj
```
