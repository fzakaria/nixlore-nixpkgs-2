From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Mon, 07 Dec 2020 01:57:13 +0000
Message-ID: <94130.c739617525@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-739617525
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if you run `xdg-user-dir PICTURES` in the gnome Alt+F2 "run a command" dialog, does it print anything in your journalctl --user
