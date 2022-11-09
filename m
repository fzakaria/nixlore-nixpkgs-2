From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File-roller extracts an empty file from apk
Date: Wed, 09 Nov 2022 13:31:07 +0000
Message-ID: <199992.c1308762650@nixpkgs.nixlore.dev>
In-Reply-To: <199992@nixpkgs.nixlore.dev>
References: <199992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199992#issuecomment-1308762650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, it works for me:

```ShellSession
$ result/bin/7zz l /tmp/mozilla_jtojnar0/EarthViewForMuzei-2.1.zip

7-Zip (z) 22.01 (x64) : Copyright (c) 1999-2022 Igor Pavlov : 2022-07-15
 64-bit locale=en_GB.UTF-8 Threads:8, ASM

Scanning the drive for archives:
1 file, 854093 bytes (835 KiB)  

Listing archive: /tmp/mozilla_jtojnar0/EarthViewForMuzei-2.1.zip

--
Path = /tmp/mozilla_jtojnar0/EarthViewForMuzei-2.1.zip
Type = zip
Physical Size = 854093

   Date      Time    Attr         Size   Compressed  Name
------------------- ----- ------------ ------------  ------------------------
2022-11-06 13:56:44 .....      1113224       853865  EarthViewForMuzei-2.1.apk
------------------- ----- ------------ ------------  ------------------------
2022-11-06 13:56:44            1113224       853865  1 files
```
