From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gtk-doc` fails to cross-compile for aarch64 on `nixos-unstable`
Date: Mon, 22 Mar 2021 18:27:16 +0000
Message-ID: <117181.c804293366@nixpkgs.nixlore.dev>
In-Reply-To: <117181@nixpkgs.nixlore.dev>
References: <117181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117181#issuecomment-804293366
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Ericson2314 also...

Likely to be another issue made discovered by the makeWrapper change, since it's an aarch64 bash being called in a cross-compilation.
