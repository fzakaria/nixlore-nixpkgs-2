From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldacbt: split headers to "dev" output
Date: Sun, 16 Apr 2023 10:26:28 +0000
Message-ID: <226442.c1510272507@nixpkgs.nixlore.dev>
In-Reply-To: <226442@nixpkgs.nixlore.dev>
References: <226442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226442#issuecomment-1510272507
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft as it confused `pipewire`:
```
pipewire> ../spa/plugins/bluez5/a2dp-codec-ldac.c:16:10: fatal error: ldacBT.h: No such file or directory
pipewire>    16 | #include <ldacBT.h>
pipewire>       |          ^~~~~~~~~~
```
