From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Wed, 21 Dec 2022 14:35:40 +0000
Message-ID: <206580.c1361392485@nixpkgs.nixlore.dev>
In-Reply-To: <206580@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#issuecomment-1361392485
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropped the removal of the qtwrapper. it's still needed and removing it could break some functionality
```
$ XDG_DATA_DIRS= ./result/bin/calibre
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
```
