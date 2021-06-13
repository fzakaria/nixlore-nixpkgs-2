From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling SD card image for Rasperry Pi (armv6l) on `nixos-unstable` branch fails
Date: Sun, 13 Jun 2021 19:47:09 +0000
Message-ID: <126755.c860261027@nixpkgs.nixlore.dev>
In-Reply-To: <126755@nixpkgs.nixlore.dev>
References: <126755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126755#issuecomment-860261027
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to cross-compiling AFAICT.

See https://github.com/NixOS/nixpkgs/pull/78430

Since this change, the behaviour for kernel modules in initrd changed in a hugely breaking way, without any kind of strategy to work around the issue.
