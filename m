From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 19 Nov 2023 22:57:40 +0000
Message-ID: <247766.c1818005522@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1818005522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the OP:

> Current running eval is on 360bbbce42a8215b35f297f42d3c878cdd79b724: https://hydra.nixos.org/eval/1801912?filter=x86_64-linux&compare=1801877

If you have access to the [community builder](https://nix-community.org/community-builder/), webkitgtk is already built there:

```
nix-copy-closure --include-outputs --from build01.nix-community.org /nix/store/z28rrfnx247s04iand6wgyril1mxvfv3-webkitgtk-2.42.2+abi=6.0 /nix/store/f37gx4ihx5wd91m2mnj24a5dvvsin5r8-webkitgtk-2.42.2+abi=6.0-dev /nix/store/lhmdfiynvaqrd3n75i8p989p18gw13hq-webkitgtk-2.42.2+abi=6.0-devdoc /nix/store/npvzckqi0c5xm6528nalnn8lnxfg0w9w-webkitgtk-2.42.2+abi=6.0-debug /nix/store/0h5957ypzz49w196l7h8yl0yl22mscl0-webkitgtk-2.42.2+abi=4.1 /nix/store/82wbpyxcvnvy7g656qqad3jzvrjpbzs1-webkitgtk-2.42.2+abi=4.1-dev /nix/store/wbm0dqj1wks80l0l3hrwjy67qmdnvxq3-webkitgtk-2.42.2+abi=4.1-devdoc /nix/store/30i6jdllv54gglg62qiyqbi4jyfy4c35-webkitgtk-2.42.2+abi=4.1-debug
```
