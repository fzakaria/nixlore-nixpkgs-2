From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Mon, 11 Jul 2022 23:14:01 +0000
Message-ID: <178256.c1181042758@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1181042758
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't realize who I was talking to, sorry: to clarify, I can confirm only changing the libelf provider from libelf to elfutils fixed it, keeping the libbpf/pahole versions identical.


@vcunat btw that repology page shows libelf isn't packaged on debian >= 9 (they're at 11 or 12? so dropped ~6 years ago) nor any rhel/fedora, stable suse or alpine > 3.9 release (wet-finger 3 years ago). That'd tend to say it's probably possible to get around without it :)
