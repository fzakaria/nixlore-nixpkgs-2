From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma: Keyboard does not work with Wayland
Date: Wed, 29 Mar 2023 16:06:07 +0000
Message-ID: <223074.c1488898402@nixpkgs.nixlore.dev>
In-Reply-To: <223074@nixpkgs.nixlore.dev>
References: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074#issuecomment-1488898402
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try logging in from a TTY, running `export QT_LOGGING_RULES="*.debug=true"`, then `startplasma-wayland &> plasma.log`. Then post the contents of `wayland.log`

Did that, clicked on the menu, typed into the search bar without seeing input, then logged out via grahical menu and mouse.
https://gist.github.com/klemensn/9c411ed07c3dd562f1182834f447e46c
