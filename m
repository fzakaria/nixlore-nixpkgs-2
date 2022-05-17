From: "iNecas" <iNecas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes at start or intermittently - Wayland/XWayland
Date: Tue, 17 May 2022 14:12:31 +0000
Message-ID: <173385.c1128923364@nixpkgs.nixlore.dev>
In-Reply-To: <173385@nixpkgs.nixlore.dev>
References: <173385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173385#issuecomment-1128923364
X-GitHub-Login: iNecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started observing this after upgrading `nix: 2.8pre20220411_f7276bc → 2.8pre20220505_f4102de`, slack was not touched during the upgrade, but I see some relevant changes when doing `diff-closures` (no versions changes though):

```
mako: +27.5 KiB
wayland: +376.0 KiB
wayland-protocols: +472.6 KiB
```
