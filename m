From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Wed, 21 Dec 2022 13:31:09 +0000
Message-ID: <206719.c1361316162@nixpkgs.nixlore.dev>
In-Reply-To: <206719@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#issuecomment-1361316162
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi Are you sure that triggers the NixOS integration test? I get this derivation on `x86_64-linux`:

```
$ nix path-info --derivation .#nixosTests.kanidm
/nix/store/6s2zld2iafz42hhwkja4dfh4fgxiwxdk-vm-test-run-kanidm.drv
```
