From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 23 Aug 2025 08:16:43 +0000
Message-ID: <216245.c3216561359@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3216561359
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added some meson options to linux-enable-ir-emitter so that we can change the config and log directories, as well as control whether they're created by meson (which won't work in Nix). Additionally, its systemd service will create those directories.

~~I'll try to create an upstream PR.~~ Created a PR at https://github.com/EmixamPP/linux-enable-ir-emitter/pull/238. In the meantime, feel free to test this.
