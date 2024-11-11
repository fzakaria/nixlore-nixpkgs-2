From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Mon, 11 Nov 2024 20:22:21 +0000
Message-ID: <241356.c2468961108@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-2468961108
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can someone check if adding
```sh
hash -r
```
[here](https://github.com/NixOS/nixpkgs/blob/7353dfc54502f0743188cf635c378a08607b5be0/pkgs/by-name/ni/nixos-install/nixos-install.sh#L248) before the `set -e` works?

(e.g. by locally copying and modifying the script, as was done before by ppl in this thread)
