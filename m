From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename `nixos-rebuild` to `nixos`
Date: Wed, 12 May 2021 12:50:08 +0000
Message-ID: <122715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122715
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that Nix commands are now all subcommands of `nix` CLI, it feels appropriate (with respect to user expectations) to do the same with `nixos` command.

Another reason is that some commands have little to do with rebuilding and there's no inherent reason they shouldn't be part of the toolkit. A good existing example is `nixos-rebuild edit`.

(keep around nixos-rebuild for backwards compatibility)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122715
