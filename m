From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210326_dd77f71 -> pre20210429_d15a196
Date: Sat, 01 May 2021 17:11:52 +0000
Message-ID: <121263.c830663708@nixpkgs.nixlore.dev>
In-Reply-To: <121263@nixpkgs.nixlore.dev>
References: <121263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121263#issuecomment-830663708
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@regnat OK, this shouldn't be merged as-is. `nix-shell` currently fails like this for me on `nixpkgs` on 78effd79f10:
```
→ ./result/bin/nix-shell -A hello                                                           [78effd79f10]
error: derivation '/nix/store/zipc1j00q8i30xaylg0fz64lf2ypx752-bash-interactive-4.4-p23.drv' does not have wanted outputs '*'
```
