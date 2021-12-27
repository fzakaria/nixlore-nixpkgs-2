From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails: error: attribute 'name' missing
Date: Mon, 27 Dec 2021 00:43:04 +0000
Message-ID: <152294.c1001266633@nixpkgs.nixlore.dev>
In-Reply-To: <152294@nixpkgs.nixlore.dev>
References: <152294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152294#issuecomment-1001266633
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue: **i'm tired**

I edit the config in my home directory and sync it to root. At some point i accidentally typed a `y` into the command, so the `services.cpupower-gui` was still there.

`[root@gaming:~]# rsync -ah --delete --progress /home/davidak/code/nixos-config/ /root/nixos/y`
