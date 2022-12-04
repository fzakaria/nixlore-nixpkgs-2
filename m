From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: add missing util-linux to $PATH
Date: Sun, 04 Dec 2022 19:39:24 +0000
Message-ID: <204297.c1336499863@nixpkgs.nixlore.dev>
In-Reply-To: <204297@nixpkgs.nixlore.dev>
References: <204297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204297#issuecomment-1336499863
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually adding `systemd.services.lxd.path = [ pkgs.util-linux ]` to my config seems to make lxd much happier for me after upgrading to 22.11, thanks :)
