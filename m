From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Mon, 16 May 2022 18:55:58 +0000
Message-ID: <148197.c1128023377@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-1128023377
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll assume we can mark this as solved by PR https://github.com/NixOS/nixpkgs/pull/172820
```
$ nix path-info -s $paths
/nix/store/2n8jvxffzl2nfz5ddj8d7lzdsv5fj6z8-linux-firmware-20220509       917908560
/nix/store/yjyakfm79gaxp6vaiix44q4md4n4s8w3-linux-firmware-20220509-xz    353962392
```
