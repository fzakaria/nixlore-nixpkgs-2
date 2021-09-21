From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible broken due to cffi package mismatch
Date: Tue, 21 Sep 2021 00:45:23 +0000
Message-ID: <138715.c923485897@nixpkgs.nixlore.dev>
In-Reply-To: <138715@nixpkgs.nixlore.dev>
References: <138715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138715#issuecomment-923485897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `release-21.05` can be compared to `master`, it is a working branch, that is then built by hydra. If the jobset meets certain conditions that results in a channel bump. When that happens the `nixos-21.05` and `nixos-21.05-small` branches are updated. The `nixos-*` branches therefore reflect the state of the respective channels.

See also https://nixos.wiki/wiki/Nix_channels.
