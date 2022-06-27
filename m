From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Mon, 27 Jun 2022 08:45:09 +0000
Message-ID: <101281.c1167062756@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1167062756
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative is to use [steam via flatpak](https://flathub.org/apps/details/com.valvesoftware.Steam):
in the config:
```
services.flatpak.enable = true;
```
then install and run it:
```
flatpak install flathub com.valvesoftware.Steam
flatpak run com.valvesoftware.Steam
```
 I didn't have any issues since doing it since flatpak was updated to >= 1.12
