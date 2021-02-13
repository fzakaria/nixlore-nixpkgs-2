From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sat, 13 Feb 2021 05:14:26 +0000
Message-ID: <112891.c778565304@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778565304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't understand about the whole discussion is that today you're perfectly able to also write units to `/etc/systemd/system`. the directory isn't immutable on NixOS. It's just that things will get hairy when a NixOS service conflicts with one that you manually put there.

Probably safe with some namespace prefix.
