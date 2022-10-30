From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Sun, 30 Oct 2022 04:08:57 +0000
Message-ID: <196502.r1161060570@nixpkgs.nixlore.dev>
In-Reply-To: <196502@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#pullrequestreview-1161060570
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

... but please add a comment explaining what this does and why we need it.  You can use my suggestion below or write your own if you prefer.

It might be worth putting these `writeTextFile`s somewhere (`pkgs/os-specific/darwin`?) where other packages can reference them.

Reviewed-by: ghost <ghost@users.noreply.github.com>
