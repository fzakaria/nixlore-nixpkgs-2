From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Mon, 07 Feb 2022 15:33:30 +0000
Message-ID: <158044.c1031599778@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#issuecomment-1031599778
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I'm getting from running it
```
; result/bin/gamehub 
def-matcher: command not found
Gtk-Message: 16:29:25.829: Failed to load module "appmenu-gtk-module"
[INFO]   - GameHub
[INFO]       Version: 0.16.1--
[INFO]       Branch:
[INFO]   - Environment
[INFO]       Distro:  NAME=NixOS
[INFO]       DE:      KDE
[INFO]       GTK:     3.24.31
[INFO]       Themes:  Breeze | Tela-black-dark
[FATAL]  [Json] json_object_get_object_member: assertion 'node != NULL' failed
[FATAL]  [Json] json_object_get_string_member: assertion 'object != NULL' failed
zsh: segmentation fault (core dumped)  result/bin/gamehub
```
