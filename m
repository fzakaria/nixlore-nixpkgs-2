From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Wed, 15 Sep 2021 11:11:36 +0000
Message-ID: <132633.c919925126@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-919925126
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m also getting `Error opening the database: SqlCipherError("Sqlcipher support is missing")` both with `nix run "github:petabyteboy/nixpkgs/feature/seshat2#element-desktop"` and `nix run github:NixOS/nixpkgs/tree/backport-132601-to-release-21.05#element-desktop`. I’m using 21.05 with flakes:

```
    "nixpkgs": {
      "locked": {
        "lastModified": 1631452463,
        "narHash": "sha256-/BMbXjACbkemEB0cULa4/DFNAHusavOzRJL/VX2FIuM=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "e85f0175e3effe9ba191d66c09e8f1b7d6362d5e",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-21.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
