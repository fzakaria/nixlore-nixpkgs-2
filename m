From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Fri, 29 Oct 2021 02:00:16 +0000
Message-ID: <141942.c954349065@nixpkgs.nixlore.dev>
In-Reply-To: <141942@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#issuecomment-954349065
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hardcodes strip but you should not use `strip` directly.
the kernel makefile defines `$(STRIP)` to `$(CROSS)strip` e.g. `arm-linux-gnueabihf-strip`
