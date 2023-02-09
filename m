From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: crashes on startup
Date: Thu, 09 Feb 2023 20:47:43 +0000
Message-ID: <215082.c1424813390@nixpkgs.nixlore.dev>
In-Reply-To: <215082@nixpkgs.nixlore.dev>
References: <215082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215082#issuecomment-1424813390
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be related to #86369.

If I run it like this, it works:
```console
QT_PLUGIN_PATH= ./result/bin/freecad
```
