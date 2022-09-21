From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 15:57:13 +0000
Message-ID: <192249.c1253907983@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1253907983
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not particularly large (1 A4 page, ~420kB) and otherwise shouldn't be too fancy. I think it was produced by our old Brother 8460N MFC, which we have replaced in the meantime. Not sure if we still have the original document though.

It happens just with this one document so far, and also we're on 1.6.0 on release-22.05.

```
❯ pdfinfo 0452_001-1.pdf
Producer:        cairo 1.16.0 (https://cairographics.org)
CreationDate:    Sun Jan 16 20:51:08 2022 CET
Custom Metadata: no
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           1
Encrypted:       no
Page size:       595.2 x 841.44 pts (A4)
Page rot:        0
File size:       414993 bytes
Optimized:       no
PDF version:     1.7
```

```
❯ exiftool -a -G1 0452_001-1.pdf
[ExifTool]      ExifTool Version Number         : 12.39
[System]        File Name                       : 0452_001-1.pdf
[System]        Directory                       : .
[System]        File Size                       : 405 KiB
[System]        File Modification Date/Time     : 2022:09:21 14:27:01+02:00
[System]        File Access Date/Time           : 2022:09:21 17:55:44+02:00
[System]        File Inode Change Date/Time     : 2022:09:21 14:27:01+02:00
[System]        File Permissions                : -rw-r--r--
[File]          File Type                       : PDF
[File]          File Type Extension             : pdf
[File]          MIME Type                       : application/pdf
[PDF]           PDF Version                     : 1.7
[PDF]           Linearized                      : No
[PDF]           Page Count                      : 1
[PDF]           Producer                        : cairo 1.16.0 (https://cairographics.org)
[PDF]           Create Date                     : 2022:01:16 20:51:08+01:00
```
