From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx(Mainline|Quic): 1.25.0 -> 1.25.1
Date: Tue, 04 Jul 2023 18:47:46 +0000
Message-ID: <238788.c1620619392@nixpkgs.nixlore.dev>
In-Reply-To: <238788@nixpkgs.nixlore.dev>
References: <238788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238788#issuecomment-1620619392
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't seem right :(
```
4 packages built:
nginxMainline nginxMainline.doc nginxQuic nginxQuic.doc

warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/w47giwqs1s5nm6m3qcr3mssqfkm7jaga-nginx-1.25.1.drv^*'
error: build log of '/nix/store/w47giwqs1s5nm6m3qcr3mssqfkm7jaga-nginx-1.25.1.drv' is not available
error: build log of '/nix/store/da98sgmrwgp9w2kxp6isz1vrjgvnnvji-nginx-1.25.1' is not available
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/w47giwqs1s5nm6m3qcr3mssqfkm7jaga-nginx-1.25.1.drv^*'
error: build log of '/nix/store/w47giwqs1s5nm6m3qcr3mssqfkm7jaga-nginx-1.25.1.drv' is not available
error: build log of '/nix/store/g9ddbfgmb2vqqgaqq1z18ddi1si32vgk-nginx-1.25.1-doc' is not available
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/l4kr0hzkjg1vz2nksd7kv9dbpypgzp9h-nginxQuic-1.25.1.drv^*'
error: build log of '/nix/store/l4kr0hzkjg1vz2nksd7kv9dbpypgzp9h-nginxQuic-1.25.1.drv' is not available
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/l4kr0hzkjg1vz2nksd7kv9dbpypgzp9h-nginxQuic-1.25.1.drv^*'
error: build log of '/nix/store/l4kr0hzkjg1vz2nksd7kv9dbpypgzp9h-nginxQuic-1.25.1.drv' is not available
```
