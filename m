From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (attempt to debug libarchive tests on ofborg)
Date: Sun, 01 May 2022 23:21:58 +0000
Message-ID: <171016.c1114365405@nixpkgs.nixlore.dev>
In-Reply-To: <171016@nixpkgs.nixlore.dev>
References: <171016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171016#issuecomment-1114365405
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000/test_option_a.log`:
```
test_option_a

cpio/test/test_option_a.c:150: st.st_atime != files[3].atime_sec
   Description: Copying file with -a should not have changed atime.
      st.st_atime=1651446884 (0x626f1464, 014233612144)
      files[3].atime_sec=1 (0x1, 01)
cpio/test/test_option_a.c:159: st.st_atime != files[4].atime_sec
   Description: Archiving file with -a should not have changed atime.
      st.st_atime=1651446884 (0x626f1464, 014233612144)
      files[4].atime_sec=1 (0x1, 01)
```
