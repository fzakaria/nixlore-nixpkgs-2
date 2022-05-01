From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (attempt to debug libarchive tests on ofborg)
Date: Sun, 01 May 2022 23:24:38 +0000
Message-ID: <171016.c1114365998@nixpkgs.nixlore.dev>
In-Reply-To: <171016@nixpkgs.nixlore.dev>
References: <171016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171016#issuecomment-1114365998
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> ls -lR /private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000/test_option_a/
total 96
-rw-r--r--  1 _nixbld1  nixbld    8  2 May 09:14 archive-a.err
-rw-r--r--  1 _nixbld1  nixbld  512  2 May 09:14 archive-a.out
-rw-r--r--  1 _nixbld1  nixbld    8  2 May 09:14 archive-no-a.err
-rw-r--r--  1 _nixbld1  nixbld  512  2 May 09:14 archive-no-a.out
drwxr-xr-x  3 _nixbld1  nixbld   96  2 May 09:14 copy-a/
-rw-r--r--  1 _nixbld1  nixbld    8  2 May 09:14 copy-a.err
-rw-r--r--  1 _nixbld1  nixbld    0  2 May 09:14 copy-a.out
drwxr-xr-x  3 _nixbld1  nixbld   96  2 May 09:14 copy-no-a/
-rw-r--r--  1 _nixbld1  nixbld    8  2 May 09:14 copy-no-a.err
-rw-r--r--  1 _nixbld1  nixbld    0  2 May 09:14 copy-no-a.out
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f0
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f1
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f2
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f3
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f4
-rw-r--r--  1 _nixbld1  nixbld    1  1 Jan  1970 f5

/private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000/test_option_a//copy-a:
total 8
-rw-r--r--  1 _nixbld1  nixbld  1  2 May 09:14 f3

/private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000/test_option_a//copy-no-a:
total 8
-rw-r--r--  1 _nixbld1  nixbld  1  2 May 09:14 f1
```
