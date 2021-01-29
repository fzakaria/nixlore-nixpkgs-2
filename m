From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.335 -> 0.343
Date: Fri, 29 Jan 2021 17:50:51 +0000
Message-ID: <111111.c769953021@nixpkgs.nixlore.dev>
In-Reply-To: <111111@nixpkgs.nixlore.dev>
References: <111111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111111#issuecomment-769953021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm This is missing an update to `outputHash`.

```
checking for references to /build/ in /nix/store/4wvrq51h1liqr150hhk0al22g5wdhlsp-hwdata-0.343...
hash mismatch in fixed-output derivation '/nix/store/23wdd0c9ndxzah9srva1pbf2wr7d6h8k-hwdata-0.343':
  wanted: sha256:101lppd1805drwd038b4njr5czzjnqqxf3xlf6v3l22wfwr2cn3l
  got:    sha256:0zxypzwncx2ql06f19wrm315fn7x2lfsrg9fhl3nr4zwvdksf7jw
error: build of '/nix/store/mh3kczw7mh3r7v9zxd1p0mk3mis7cf1r-hwdata-0.343.drv' failed
```
