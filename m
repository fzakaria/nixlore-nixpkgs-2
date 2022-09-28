From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Wed, 28 Sep 2022 14:47:14 +0000
Message-ID: <192659.c1261026214@nixpkgs.nixlore.dev>
In-Reply-To: <192659@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#issuecomment-1261026214
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apps that had the same issue and that were fixed by this patch:
- vscode
- signal
- slack (the decorations are buggy)
- micropad

Apps that didn't have this issue but still work the same:
- chromium
- google-chrome
- brave

I tried but couldn't test:
- discord (doesn't launch on wayland, before and after)
- jitsi-meet-electron (ignores wayland flags, before and after)
