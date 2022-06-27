From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 3.3.0 -> 3.4.0
Date: Mon, 27 Jun 2022 11:44:08 +0000
Message-ID: <178260.c1167250029@nixpkgs.nixlore.dev>
In-Reply-To: <178260@nixpkgs.nixlore.dev>
References: <178260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178260#issuecomment-1167250029
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't seem related but I'm not sure if this is a good test at all:
```
nix why-depends --impure --expr 'import ./. {system="x86_64-darwin";}' --derivation stdenv libaom
```
```
'/nix/store/23gqc0yj3nf24vcvsvbafgbm37jyg2hi-stdenv-darwin.drv' does not depend on '/nix/store/awf6bbq5j7vlgk2zvpqkan8dbf7fyyzs-libaom-3.4.0.drv'
```
