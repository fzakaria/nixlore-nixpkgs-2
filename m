From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Mon, 01 Apr 2024 10:27:11 +0000
Message-ID: <95412.c2029544473@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-2029544473
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems to be due to "libappindicator-gtk3" being installed.

`libappindicator` is for tray support, while `appmenu-gtk3-module` is about global menu.

  That's how it looks
I have my taskbar on the top of the screen, and there is the global menu to the right of start menu button. That is, this application menu is being rendered on the taskbar.

  ![image](https://github.com/NixOS/nixpkgs/assets/6235312/d71dc4c9-7e85-4d00-ba94-06d7f34b90bc)

>  Do you have any examples of other gtk3 apps not supporting the appmenu?

`xournalpp`, `virt-manager`, `mate-terminal` packages only have the global menu when appmenu-gtk-module is installed, so this is still relevant for plasma6 on NixOS master.
