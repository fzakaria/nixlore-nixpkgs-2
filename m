From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove unused "system tarball" modules
Date: Mon, 11 Jul 2022 22:42:48 +0000
Message-ID: <181024.c1180974954@nixpkgs.nixlore.dev>
In-Reply-To: <181024@nixpkgs.nixlore.dev>
References: <181024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181024#issuecomment-1180974954
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might be using this (cc @dasJ). This is where `system.build.tarball` comes from, right?

However, we don't depend on this being in nixpkgs like this, AFAICT.

@Mindavi do you mean `nixpkgs.tarball`? That's something else entirely.

Edit: nvm, just read some more code, we call `nixos/lib/make-system-tarball.nix` directly, so disregard.
