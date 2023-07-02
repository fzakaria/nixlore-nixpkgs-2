From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: bwrap: can't chdir to $PWD: no such file or directory
Date: Sun, 02 Jul 2023 19:22:47 +0000
Message-ID: <241151.c1616780708@nixpkgs.nixlore.dev>
In-Reply-To: <241151@nixpkgs.nixlore.dev>
References: <241151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241151#issuecomment-1616780708
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `compile` fails as well, but it does work under `/tmp`, just like it works under `/home`. What I have is a separate disk mounted directly under root (`/sb`) and then within that directory I have my projects folder (`/sb/d`), so for reproduction it might help to create a disk image (or tmpfs) and mount that under `/` as well.

(I wouldn’t be surprised if there's a bug not in packaging but in platformio directly, but I’m not familiar enough with any of the involved projects to tell)
