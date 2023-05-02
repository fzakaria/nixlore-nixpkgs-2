From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE, unable to read dark/light color scheme preference
Date: Tue, 02 May 2023 19:09:54 +0000
Message-ID: <202810.c1532008182@nixpkgs.nixlore.dev>
In-Reply-To: <202810@nixpkgs.nixlore.dev>
References: <202810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202810#issuecomment-1532008182
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the unstable channel and am experiencing this. Adding this as a login script in the Plasma options works sufficiently as a workaround, at least for me:

``` bash
#!/usr/bin/env bash
systemctl --user restart xdg-desktop-portal plasma-xdg-desktop-portal-kde
```
