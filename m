From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications use Windows style regardless of style selected in KDE settings
Date: Mon, 12 Oct 2020 04:01:24 +0000
Message-ID: <98268.c706844510@nixpkgs.nixlore.dev>
In-Reply-To: <98268@nixpkgs.nixlore.dev>
References: <98268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98268#issuecomment-706844510
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with KeePassXC:

```console
$ keepassxc -style=Breeze
QApplication: invalid style override 'Breeze' passed, ignoring it.
        Available styles: Breeze, Windows, Fusion
```

But setting `-style=Fusion` or `-style=Windows` explicitly actually works, so the problem is Breeze-specific, at least on my machine. I confirmed the same thing with `qjackctl` just now.
