From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 11 Jan 2021 00:10:45 +0000
Message-ID: <100655.c757568779@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-757568779
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress using a custom `glibc` build that allows /etc/ld.so.cache to be read. This might prevent this approach from being accepted into Nixpkgs, the NixOS maintainers might prefer a compromise like [#59595](https://github.com/NixOS/nixpkgs/pull/59595) + SteamRT supporting a Nix-specific cache path. Can get the runtime launch an xterm, but the graphics drivers aren't passed through yet.

https://gist.github.com/jbalme/a2584a0320459145350eceecfa65dbaa
