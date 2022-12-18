From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal: add missing wayland lib as runtime dependency
Date: Sun, 18 Dec 2022 19:07:26 +0000
Message-ID: <206737.c1356855806@nixpkgs.nixlore.dev>
In-Reply-To: <206737@nixpkgs.nixlore.dev>
References: <206737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206737#issuecomment-1356855806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens if you put the following content in `~/.config/chromium-flags.conf`

```
 --ozone-platform-hint=auto
 --enable-features=WaylandWindowDecorations
```
