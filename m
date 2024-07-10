From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yed: cannot build derivation "cannot find zipfile directory"
Date: Wed, 10 Jul 2024 19:29:27 +0000
Message-ID: <107756.c2221270179@nixpkgs.nixlore.dev>
In-Reply-To: <107756@nixpkgs.nixlore.dev>
References: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756#issuecomment-2221270179
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to still happen:

```
error: builder for '/nix/store/058nm33qpzli34y66jy04wl6xbimmnh5-source.drv' failed with exit code 1;
       last 10 log lines:
       > 100  132k    0  132k    0     0   107k      0 --:--:--  0:00:01 --:--:--  139k
       > unpacking source archive /build/yEd-3.23.2.zip
       > [/build/yEd-3.23.2.zip]
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /build/yEd-3.23.2.zip or
       >         /build/yEd-3.23.2.zip.zip, and cannot find /build/yEd-3.23.2.zip.ZIP, period.
       > do not know how to unpack source archive /build/yEd-3.23.2.zip
       For full logs, run 'nix log /nix/store/058nm33qpzli34y66jy04wl6xbimmnh5-source.drv'.


```
