From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Wed, 21 Dec 2022 15:40:55 +0000
Message-ID: <206580.c1361520348@nixpkgs.nixlore.dev>
In-Reply-To: <206580@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#issuecomment-1361520348
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dropped the removal of the qtwrapper. it's still needed and removing it could break some functionality
> ```
> $ XDG_DATA_DIRS= ./result/bin/calibre
> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
> ```

Thanks! Haven't tested it on another DE
