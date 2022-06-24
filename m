From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improving NixOS support of flake
Date: Fri, 24 Jun 2022 06:48:37 +0000
Message-ID: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am installing a new NixOS system on my new pad. In the meantime, I am switching to a flake-based NixOS configuration.

During the installation process I have found a few inconveniences in the related tools, so here is an issue to collect ideas for improvements on such tools.

Some ideas I have got so far:

1. [`nixos-generate-config` does not generate flake-friendly configuration](https://discourse.nixos.org/t/flake-and-hardware-configuration-nix/19920).
2. If the installation process involves a long building process, `bar-with-logs` is more suitable than the default `bar` log format. `nix` already has an option `-L` or `--print-build-logs`, but `nixos-rebuild` provides no way to supply such an option.
3. `nixosSystem` does not provide a default `system.configurationRevision` attribute, although `configurationRevision` is built-in (to `nixos-version`).

I will collect other ideas during my installation process, other ideas are welcome. I will create a patch later.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178837
