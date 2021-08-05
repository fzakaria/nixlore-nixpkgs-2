From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: netcat doesn't work on macos
Date: Thu, 05 Aug 2021 12:40:06 +0000
Message-ID: <101601.c893426009@nixpkgs.nixlore.dev>
In-Reply-To: <101601@nixpkgs.nixlore.dev>
References: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601#issuecomment-893426009
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively if we were to patch it, would it be enough to pick higher bits for `SOCK_CLOEXEC` and `SOCK_NONBLOCK` in https://github.com/libressl-portable/portable/blob/c054aaea36b0b797dbcc65b5c49bf69b921e1e08/include/compat/sys/socket.h in the hopes of avoiding collisions?
