From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype for Linux: autostart doesn't work
Date: Mon, 06 Sep 2021 01:54:41 +0000
Message-ID: <136779.c913280662@nixpkgs.nixlore.dev>
In-Reply-To: <136779@nixpkgs.nixlore.dev>
References: <136779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136779#issuecomment-913280662
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tixati on portable mode has an issue like this. It creates a desktop file on `~/.local/share/applications`.

It's annoying AF and the best you can do now is to ignore the shortcut or delete it every time.

For autostart I recommend using the DE/WM provided way passing the command of the program, user systemd units are also an option and are used for apps like flameshot.
