From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Tue, 29 Dec 2020 21:21:05 +0000
Message-ID: <93199.c752245861@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-752245861
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know maybe you need both of those at the end of your `~/.config/sway/config`

```
exec systemctl --user import-environment
exec systemctl --user start graphical-session.target
```
like stated in https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-751129627. I just did not mention it because for @fadenb it did not seem to be required.
