From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartmontools driverdb hash mismatch
Date: Sun, 21 Feb 2021 12:47:45 +0000
Message-ID: <113894.c782852580@nixpkgs.nixlore.dev>
In-Reply-To: <113894@nixpkgs.nixlore.dev>
References: <113894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113894#issuecomment-782852580
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the difference between the cached and the downloaded file is:
```
$ diff js7qm50ymj0rwbqny853zwqdz1mi22b1-smartmontools-drivedb.h /tmp/drivedb.h\?format\=raw 
71c71
<   { "VERSION: 7.2/5163 2021-01-10 15:52:20 $Id: drivedb.h 5164 2021-01-10 16:24:36Z chrfranke $",
---
>   { "VERSION: 7.2/5163 2021-01-10 15:52:20 $Id$",
```
