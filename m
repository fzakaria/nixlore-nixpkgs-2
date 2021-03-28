From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidinet: 0.6.3 -> 0.9.1
Date: Sun, 28 Mar 2021 18:25:46 +0000
Message-ID: <115506.c808937562@nixpkgs.nixlore.dev>
In-Reply-To: <115506@nixpkgs.nixlore.dev>
References: <115506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115506#issuecomment-808937562
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary doesn't crash when I run it, but nothing happens probably because I use a DE without a tray (Gnome):

```
QObject::connect: No such signal QPlatformNativeInterface::systemTrayWindowChanged(QScreen*)
```

It still LGTM, merging.
