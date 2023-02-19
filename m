From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 6.04 -> 6.06
Date: Sun, 19 Feb 2023 16:03:59 +0000
Message-ID: <215377.c1436026244@nixpkgs.nixlore.dev>
In-Reply-To: <215377@nixpkgs.nixlore.dev>
References: <215377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215377#issuecomment-1436026244
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `xscreensaver-demo` fails with `Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.`

I wonder if the proper approach is to wrap _only_ it to find the GTK stuff…
