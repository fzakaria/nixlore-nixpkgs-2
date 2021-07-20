From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bitstring: 3.1.7 -> 3.1.9
Date: Tue, 20 Jul 2021 21:23:08 +0000
Message-ID: <130863.c883717627@nixpkgs.nixlore.dev>
In-Reply-To: <130863@nixpkgs.nixlore.dev>
References: <130863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130863#issuecomment-883717627
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `chia` to fail on nixos x86_64:

```
ERROR: Could not find a version that satisfies the requirement bitstring==3.1.7 (from chia-blockchain)
ERROR: No matching distribution found for bitstring==3.1.7
```
