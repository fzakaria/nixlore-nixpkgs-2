From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: allow specifying a protocol for a remote-builder when using `pkgs.nixUnstable`
Date: Mon, 26 Oct 2020 13:38:43 +0000
Message-ID: <100756.c716551742@nixpkgs.nixlore.dev>
In-Reply-To: <100756@nixpkgs.nixlore.dev>
References: <100756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100756#issuecomment-716551742
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example is chroot stores in NixOS containers where `/nix/store` is not writable. In that case the store URL is just a path.

`sshUser` and `sshKey` are obsolete when you specify a full store URL since you can just include them in the URL (e.g. `ssh://user@example.org?ssh-key=/path`).
