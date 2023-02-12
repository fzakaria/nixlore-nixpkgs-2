From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_modemmanager:_1.18.12_=E2=86=92_1.20.4?=
Date: Sun, 12 Feb 2023 16:56:09 +0000
Message-ID: <214086.c1427079164@nixpkgs.nixlore.dev>
In-Reply-To: <214086@nixpkgs.nixlore.dev>
References: <214086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214086#issuecomment-1427079164
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, as it turns out this package _should_ have failed to build, and only worked due to a [regression in Nix](https://github.com/NixOS/nix/issues/7813).

From the OfBorg log:

```
Installing /build/source/build/data/org.freedesktop.ModemManager1.conf to /etc/dbus-1/system.d
```

This should not have worked.
