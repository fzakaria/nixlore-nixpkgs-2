From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Sun, 11 Jul 2021 00:51:24 +0000
Message-ID: <129902.c877723252@nixpkgs.nixlore.dev>
In-Reply-To: <129902@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#issuecomment-877723252
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default config hardcodes icon dirs, i'll try to fix it

```icon_dirs = [
    '/usr/share/icons/hicolor/scalable/apps',
    '/usr/share/icons/hicolor/48x48/apps',
    '/usr/share/pixmaps',
]
```

reported upstream
https://todo.sr.ht/~tsdh/swayr/3
