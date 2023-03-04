From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] someblocks: init at 1.0.1
Date: Sat, 04 Mar 2023 22:46:34 +0000
Message-ID: <219543.c1454911358@nixpkgs.nixlore.dev>
In-Reply-To: <219543@nixpkgs.nixlore.dev>
References: <219543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219543#issuecomment-1454911358
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds successfully.
```
gabriel@pop-os:/tmp$ nix-build $NIXPKGS -A someblocks
/nix/store/gyjd7malmh6j34pn4iav3a74w4sqqdh3-someblocks-1.0.1
gabriel@pop-os:/tmp$ ls result
bin  share
gabriel@pop-os:/tmp$ tree result
result
├── bin
│   └── someblocks
└── share
    └── man
        └── man1
            └── someblocks.1.gz
```
