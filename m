From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Thu, 09 Jul 2020 17:00:16 +0000
Message-ID: <92271.c656241860@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-656241860
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no way to configure the user service with nixos?

Actually I also have to fix permissions of the created files with inotify, because syncthing can't create them as my user if it runs as another user. A workaround for that would be to let syncthing run as root or with capabilities like `CAP_CHOWN`. Or as @mrVanDalo suggested running it as your own user.
