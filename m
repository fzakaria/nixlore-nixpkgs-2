From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Wed, 07 Apr 2021 02:12:00 +0000
Message-ID: <114051.c814549721@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-814549721
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a similar issue with a missing Python module in hplip; this is preventing me from installing a new printer (since CUPS seems to be incapable of discovering this HP printer on its own).

```
$ nix run nixpkgs.hplipWithPlugin -c sudo hp-setup

HP Linux Imaging and Printing System (ver. 3.20.11)
Printer/Fax Setup Utility ver. 9.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: No module named 'PyQt5.sip'
```
