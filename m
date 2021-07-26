From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: mount-pstore.service improvements
Date: Mon, 26 Jul 2021 14:51:04 +0000
Message-ID: <124431.c886771161@nixpkgs.nixlore.dev>
In-Reply-To: <124431@nixpkgs.nixlore.dev>
References: <124431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124431#issuecomment-886771161
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it there isn't really any way good way to tell whether a persistent store is available (since there are a number of possibilities) until the kernel does or doesn't manage to use it.

You will want to simply add `systemd.services.mount-pstore.enable = false` to your configuration to suppress this.
