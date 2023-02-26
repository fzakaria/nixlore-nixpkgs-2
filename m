From: "milachew" <milachew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center dies on clicking "View and Customize Shortcuts"
Date: Sun, 26 Feb 2023 10:48:22 +0000
Message-ID: <188404.c1445326403@nixpkgs.nixlore.dev>
In-Reply-To: <188404@nixpkgs.nixlore.dev>
References: <188404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188404#issuecomment-1445326403
X-GitHub-Login: milachew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure the problem still exists?
On my configuration, it doesn't exist.

NixOS 22.11, Linux 5.15.93, has installed from graphical installation.

On _configuration.nix_ I have deleted all `i18n` lines, left only `i18n.supportedLocales` which set to `"all"`.

![изображение](https://user-images.githubusercontent.com/113530911/221405654-95087237-1ad7-43c9-bb53-bf3749596d88.png)
