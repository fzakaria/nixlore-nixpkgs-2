From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Electron: Ozone/Wayland broken with wlroots 0.15
Date: Tue, 15 Feb 2022 09:52:25 +0000
Message-ID: <156352.c1040070165@nixpkgs.nixlore.dev>
In-Reply-To: <156352@nixpkgs.nixlore.dev>
References: <156352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156352#issuecomment-1040070165
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-chrome-stable` runs fine for me when run with `google-chrome-stable --features=UseOzonePlatform -ozone-platform=wayland`

```
~ $ google-chrome-stable --version
Google Chrome 98.0.4758.80
~ $ sway --version
sway version 1.7
```

EDIT:
Also runs fine with `NIXOS_OZONE_WL=y google-chrome-stable`

EDIT 2:
Also note that Chrome now has an option to enable Ozone/Wayland via `chrome://flags/#ozone-platform-hint`. I guess at some point `Auto` will become the default and we don't need this environment variable anymore.
