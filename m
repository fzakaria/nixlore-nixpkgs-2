From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patool: fix the non-use of hard-coded binary
Date: Thu, 05 May 2022 17:00:46 +0000
Message-ID: <145130.c1118837913@nixpkgs.nixlore.dev>
In-Reply-To: <145130@nixpkgs.nixlore.dev>
References: <145130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145130#issuecomment-1118837913
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please verify that the following is correct

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-145130]$ PATH="" /nix/store/rx6a33kkr6qj05rjx0c3ss0xa327j07x-python3.9-pat[89/310]
/bin/patool formats
Archive programs of patool 1.12
Archive programs are searched in the following directories:
/nix/store/33hlmb4afkk7l2fapfik80m6yknjxq10-python3-3.9.12/bin:/nix/store/rx6a33kkr6qj05rjx0c3ss0xa327j07x-python3.9-pat
ool-1.12/bin

7z files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z (rar archives not supported)
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z (rar archives not supported)
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z (rar archives not supported)
     create: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z (rar archives not supported)
ace files:
       list: - (no program found; install unace)
    extract: - (no program found; install unace)
       test: - (no program found; install unace)
     create: - (not supported)
adf files:
       list: - (no program found; install unadf)
    extract: - (no program found; install unadf)
       test: - (no program found; install unadf)
     create: - (not supported)
alzip files:
       list: - (no program found; install unalz)
    extract: - (no program found; install unalz)
       test: - (no program found; install unalz)
     create: - (not supported)
ape files:
       list: py_echo
    extract: - (no program found; install mac)
       test: - (no program found; install mac)
     create: - (no program found; install mac)
ar files:
       list: - (no program found; install ar)
    extract: - (no program found; install ar)
       test: - (no program found; install ar)
     create: - (no program found; install ar)
arc files:
       list: - (no program found; install arc)
    extract: - (no program found; install arc)
       test: - (no program found; install arc)
     create: - (no program found; install arc)
arj files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z     create: - (no program found; install arj)
bzip2 files:       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7zcab files:
       list: /nix/store/gjy43l9sp02819yzfcf5g0maarah8jvc-cabextract-1.9.1/bin/cabextract
    extract: /nix/store/gjy43l9sp02819yzfcf5g0maarah8jvc-cabextract-1.9.1/bin/cabextract
       test: /nix/store/gjy43l9sp02819yzfcf5g0maarah8jvc-cabextract-1.9.1/bin/cabextract
     create: - (no program found; install lcab)
chm files:
       list: - (not supported)
    extract: - (no program found; install archmage or extract_chmLib)
       test: - (no program found; install archmage)
     create: - (not supported)
compress files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/13y9c8f2jxwmszbnlp86qrzb1bvyl95a-gzip-1.12/bin/gzip
       test: /nix/store/13y9c8f2jxwmszbnlp86qrzb1bvyl95a-gzip-1.12/bin/gzip
     create: - (no program found; install compress)
cpio files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: - (no program found; install cpio or bsdcpio)
deb files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: - (not supported)
dms files:
       list: - (no program found; install xdms)
    extract: - (no program found; install xdms)
       test: - (no program found; install xdms)
     create: - (not supported)
flac files:
       list: py_echo
    extract: - (no program found; install flac)
       test: - (no program found; install flac)
     create: - (no program found; install flac)
gzip files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
iso files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: - (no program found; install genisoimage)
lrzip files:
       list: py_echo
    extract: - (no program found; install lrzip)
       test: - (no program found; install lrzip)
     create: - (no program found; install lrzip)
lzh files:
       list: - (no program found; install lha)
    extract: - (no program found; install lha)
       test: - (no program found; install lha)
     create: - (no program found; install lha)
lzip files:
       list: py_echo
    extract: /nix/store/ygmnlmf8hwsdm2pgf27rpm1b5lvhzra7-lzip-1.22/bin/lzip
       test: /nix/store/ygmnlmf8hwsdm2pgf27rpm1b5lvhzra7-lzip-1.22/bin/lzip
     create: /nix/store/ygmnlmf8hwsdm2pgf27rpm1b5lvhzra7-lzip-1.22/bin/lzip
lzma files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: /nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/bin/lzma
lzop files:
       list: - (no program found; install lzop)
    extract: - (no program found; install lzop)
       test: - (no program found; install lzop)
     create: - (no program found; install lzop)
rar files:
       list: - (no program found; install rar)
    extract: - (no program found; install rar)
       test: - (no program found; install rar)
     create: - (no program found; install rar)
rpm files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: - (not supported)
rzip files:
       list: py_echo
    extract: - (no program found; install rzip)
       test: - (not supported)
     create: - (no program found; install rzip)
shar files:
       list: - (not supported)
    extract: - (no program found; install unshar)
       test: - (not supported)
     create: - (no program found; install shar)
shn files:
       list: py_echo
    extract: - (no program found; install shorten)
       test: - (not supported)
     create: - (no program found; install shorten)
tar files:
       list: /nix/store/7dc5r0a6xy7mglbi57hmhvcwm1nqjwiz-gnutar-1.34/bin/tar (supported compressions: bzip2, gzip, lzip,
 lzma, xz)
    extract: /nix/store/7dc5r0a6xy7mglbi57hmhvcwm1nqjwiz-gnutar-1.34/bin/tar (supported compressions: bzip2, gzip, lzip,
 lzma, xz)
       test: /nix/store/7dc5r0a6xy7mglbi57hmhvcwm1nqjwiz-gnutar-1.34/bin/tar (supported compressions: bzip2, gzip, lzip,
 lzma, xz)
     create: /nix/store/7dc5r0a6xy7mglbi57hmhvcwm1nqjwiz-gnutar-1.34/bin/tar (supported compressions: bzip2, gzip, lzip,
 lzma, xz)
vhd files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: - (not supported)
xz files:
       list: /nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/bin/xz
    extract: /nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/bin/xz
       test: /nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/bin/xz
     create: /nix/store/0fnnx443l6107v99719vd9n04wrznmas-xz-5.2.5-bin/bin/xz
zip files:
       list: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
    extract: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
       test: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
     create: /nix/store/zbblc1dskij305ff4bn1n5fbminx87h6-p7zip-17.04/bin/7z
zoo files:
       list: - (no program found; install zoo)
    extract: - (no program found; install zoo)
       test: - (no program found; install zoo)
     create: - (no program found; install zoo)
zpaq files:
       list: /nix/store/9g82129l56ygx1qwgi13hr7yxdp2ri0i-zpaq-7.15/bin/zpaq
    extract: /nix/store/9g82129l56ygx1qwgi13hr7yxdp2ri0i-zpaq-7.15/bin/zpaq
       test: /nix/store/9g82129l56ygx1qwgi13hr7yxdp2ri0i-zpaq-7.15/bin/zpaq
     create: /nix/store/9g82129l56ygx1qwgi13hr7yxdp2ri0i-zpaq-7.15/bin/zpaq
